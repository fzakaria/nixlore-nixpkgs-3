From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ipmiview: 2.11.0 -> 2.12.0
Date: Sat, 03 Jun 2017 22:41:57 +0000
Message-ID: <26337.c306005740@nixpkgs.nixlore.dev>
In-Reply-To: <26337@nixpkgs.nixlore.dev>
References: <26337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26337#issuecomment-306005740
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it's looking for iKVM.jar, where should I put it? I tried wrapping it but it didn't work.

I tried this:

```
      makeWrapper $out/jre/bin/java $out/bin/iKVM.jar \
        --add-flags "-jar $out/iKVM.jar"

```
and this:

```
      makeWrapper $out/jre/bin/java $out/share/java/iKVM.jar \
        --add-flags "-jar $out/iKVM.jar"
```

```
[pid 32358] execve("/home/john/.local/bin/java", ["java", "-Djava.library.path=.", "-jar", "iKVM.jar", "172.20.30.3", "ADMIN", "REDACTED", "null", "5900", "623", "0", "0"], [/* 91 vars */]) = -1 ENOENT (No such file or directory)
[pid 32358] execve("/home/john/.node_modules/bin/java", ["java", "-Djava.library.path=.", "-jar", "iKVM.jar", "172.20.30.3", "ADMIN", "REDACTED", "null", "5900", "623", "0", "0"], [/* 91 vars */]) = -1 ENOENT (No such file or directory)
[pid 32358] execve("/home/john/bin/java", ["java", "-Djava.library.path=.", "-jar", "iKVM.jar", "172.20.30.3", "ADMIN", "REDACTED", "null", "5900", "623", "0", "0"], [/* 91 vars */]) = -1 ENOENT (No such file or directory)
[pid 32358] execve("/run/wrappers/bin/java", ["java", "-Djava.library.path=.", "-jar", "iKVM.jar", "172.20.30.3", "ADMIN", "REDACTED", "null", "5900", "623", "0", "0"], [/* 91 vars */]) = -1 ENOENT (No such file or directory)
[pid 32358] execve("/run/wrappers/bin/java", ["java", "-Djava.library.path=.", "-jar", "iKVM.jar", "172.20.30.3", "ADMIN", "REDACTED", "null", "5900", "623", "0", "0"], [/* 91 vars */]) = -1 ENOENT (No such file or directory)
[pid 32358] execve("/home/john/.nix-profile/bin/java", ["java", "-Djava.library.path=.", "-jar", "iKVM.jar", "172.20.30.3", "ADMIN", "REDACTED", "null", "5900", "623", "0", "0"], [/* 91 vars */]) = -1 ENOENT (No such file or directory)
[pid 32358] execve("/home/john/.nix-profile/sbin/java", ["java", "-Djava.library.path=.", "-jar", "iKVM.jar", "172.20.30.3", "ADMIN", "REDACTED", "null", "5900", "623", "0", "0"], [/* 91 vars */]) = -1 ENOENT (No such file or directory)
[pid 32358] execve("/home/john/.nix-profile/lib/kde4/libexec/java", ["java", "-Djava.library.path=.", "-jar", "iKVM.jar", "172.20.30.3", "ADMIN", "REDACTED", "null", "5900", "623", "0", "0"], [/* 91 vars */]) = -1 ENOENT (No such file or directory)
[pid 32358] execve("/nix/var/nix/profiles/default/bin/java", ["java", "-Djava.library.path=.", "-jar", "iKVM.jar", "172.20.30.3", "ADMIN", "REDACTED", "null", "5900", "623", "0", "0"], [/* 91 vars */]) = -1 ENOENT (No such file or directory)
[pid 32358] execve("/nix/var/nix/profiles/default/sbin/java", ["java", "-Djava.library.path=.", "-jar", "iKVM.jar", "172.20.30.3", "ADMIN", "REDACTED", "null", "5900", "623", "0", "0"], [/* 91 vars */]) = -1 ENOENT (No such file or directory)
[pid 32358] execve("/nix/var/nix/profiles/default/lib/kde4/libexec/java", ["java", "-Djava.library.path=.", "-jar", "iKVM.jar", "172.20.30.3", "ADMIN", "REDACTED", "null", "5900", "623", "0", "0"], [/* 91 vars */]) = -1 ENOENT (No such file or directory)
[pid 32358] execve("/run/current-system/sw/bin/java", ["java", "-Djava.library.path=.", "-jar", "iKVM.jar", "172.20.30.3", "ADMIN", "REDACTED", "null", "5900", "623", "0", "0"], [/* 91 vars */]) = -1 ENOENT (No such file or directory)
[pid 32358] execve("/run/current-system/sw/sbin/java", ["java", "-Djava.library.path=.", "-jar", "iKVM.jar", "172.20.30.3", "ADMIN", "REDACTED", "null", "5900", "623", "0", "0"], [/* 91 vars */]) = -1 ENOENT (No such file or directory)
[pid 32358] execve("/run/current-system/sw/lib/kde4/libexec/java", ["java", "-Djava.library.path=.", "-jar", "iKVM.jar", "172.20.30.3", "ADMIN", "REDACTED", "null", "5900", "623", "0", "0"], [/* 91 vars */]) = -1 ENOENT (No such file or directory)
[pid 32358] +++ exited with 255 +++
[pid 32296] --- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=32358, si_uid=1000, si_status=255, si_utime=0, si_stime=0} ---
```
