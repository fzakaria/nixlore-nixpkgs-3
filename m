From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken swraid boot/shutdown sequence
Date: Thu, 05 May 2016 13:12:39 +0000
Message-ID: <15226.c217149137@nixpkgs.nixlore.dev>
In-Reply-To: <15226@nixpkgs.nixlore.dev>
References: <15226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15226#issuecomment-217149137
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@viric, @dezgeg: This is quite error-prone as every user space process can run with an empty cmdline as well, see here for a PoC:
``` nix
with import <nixpkgs> {};

let
  compile = text: runCommand "test" { inherit text; } ''
    echo "$text" | gcc -o "$out" -xc -
  '';

  shady = compile ''
    #include <stdio.h>
    #include <unistd.h>
    int main(void) {
      char *argv[] = {"", NULL};

      if (fork() > 0) return 0;
      if (fork() > 0) return 0;

      execve("${compile ''
        #include <stdio.h>
        #include <unistd.h>
        int main(void) {
          FILE *f;
          f = fopen("pidfile", "w+");
          fprintf(f, "%d\n", getpid());
          fclose(f);
          return sleep(60);
        }
      ''}", argv, NULL);
      return 0;
    }
  '';

in vmTools.runInLinuxVM (runCommand "test" {} ''
  "${shady}"
  while [ ! -s pidfile ]; do sleep 0.01; done
  upid="$(< pidfile)"
  kpid=2
  echo "User space cmdline: \"$(< "/proc/$upid/cmdline")\""
  cat "/proc/$upid/stat"
  echo "Kthread cmdline: \"$(< /proc/$kpid/cmdline)\""
  cat "/proc/$kpid/stat"
'')
```
Output:
```
User space cmdline: ""
145 (p7ppn374d5yj4bz) S 1 0 0 0 -1 1077936128 57 0 0 0 0 0 0 0 20 0 1 0 114 4284416 46 18446744073709551615 4194304 4196812 140726941414416 140726941414120 139674915616640 0 0 4 0 1 0 0 17 0 0 0 0 0 0 6293968 6294568 27910144 140726941417414 140726941417415 140726941417415 140726941417415 0
Kthread cmdline: ""
2 (kthreadd) S 0 0 0 0 -1 2129984 0 0 0 0 0 0 0 0 20 0 1 0 4 0 0 18446744073709551615 0 0 0 0 0 0 0 2147483647 0 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
```
