From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ipmiview: 2.11.0 -> 2.12.0
Date: Sun, 04 Jun 2017 22:09:05 +0000
Message-ID: <26337.c306070556@nixpkgs.nixlore.dev>
In-Reply-To: <26337@nixpkgs.nixlore.dev>
References: <26337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26337#issuecomment-306070556
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, that helped, Now at least the error is gone but when I click the button to launch the KVM console nothing happens. 

`strace` shows the following when I launch the KVM console: 

```
[pid 16934] execve("/nix/store/fypifsmnf4yxqjs328dzd12h6j2v8sgq-IPMIView-20151223/jre/bin/java", ["java", "-Djava.library.path=.", "-jar", "iKVM.jar", "172.20.30.3", "ADMIN", "REDACTED", "null", "5900", "623", "0", "0"], [/* 90 vars */]) = 0
[pid 16934] +++ exited with 1 +++
[pid 16909] --- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=16934, si_uid=1000, si_status=1, si_utime=0, si_stime=0} ---
```
