From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: write our hostname to /etc/hosts
Date: Sat, 17 Sep 2016 18:24:33 +0000
Message-ID: <18183.c247795587@nixpkgs.nixlore.dev>
In-Reply-To: <18183@nixpkgs.nixlore.dev>
References: <18183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18183#issuecomment-247795587
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found a bug: glibc seems not read /etc/nsswitch.conf at all:
```
strace getent hosts hostname 2>&1 | grep nsswitch
```
The output should actually be more like this:
```
$ strace getent hosts <hostname> 2>&1 | grep nsswitch                                                                                  
open("/etc/nsswitch.conf", O_RDONLY|O_CLOEXEC) = 3
read(3, "# Begin /etc/nsswitch.conf\n\npass"..., 512) = 234
```
**Update** maybe this is because of nscd?
