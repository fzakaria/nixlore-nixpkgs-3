From: "kojiromike" <kojiromike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell uses hobbled bash in user PATH
Date: Thu, 08 Jun 2017 13:59:31 +0000
Message-ID: <26427.c307112120@nixpkgs.nixlore.dev>
In-Reply-To: <26427@nixpkgs.nixlore.dev>
References: <26427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26427#issuecomment-307112120
X-GitHub-Login: kojiromike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not that `nix-shell` _starts_ with the bad bash, but it still modifies `PATH` in such a way that that bash is on top. So any command that itself subs to bash gets the wrong bash.
```
$ type bash
bash is /run/current-system/sw/bin/bash
$ bash -c 'type complete'
complete is a shell builtin
$ grep fi3mbd /etc/nix/nix.conf
build-sandbox-paths =  /bin/sh=/nix/store/fi3mbd2ml4pbgzyasrlnp0wyy6qi48fh-bash-4.4-p5/bin/bash /nix/store/7crrmih8c52r8fbnqb933dxrsp44md93-glibc-2.25 /nix/store/fi3mbd2ml4pbgzyasrlnp0wyy6qi48fh-bash-4.4-p5
$ echo $PATH | grep -o fi3mbd || echo nope
nope
$ nix-shell
...
nix-shell $ echo $PATH | grep -o fi3mbd || echo nope
fi3mbd
fi3mbd
nix-shell $ type bash
bash is /nix/store/fi3mbd2ml4pbgzyasrlnp0wyy6qi48fh-bash-4.4-p5/bin/bash
nix-shell $ bash -c 'type complete'
bash: line 0: type: complete: not found
```
And my real-world problem:
```
nix-shell $ salt-run state.orch update.preprod
[WARNING ] Attempt to run a shell command with what may be an invalid shell! Check to ensure that the shell </nix/store/fi3mbd2ml4pbgzyasrlnp0wyy6qi48fh-bash-4.4-p5/bin/bash> is valid for this user.
[ERROR   ] Template was specified incorrectly: False
```
