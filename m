From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Popcorn time changed their package format / download source
Date: Tue, 14 Jul 2015 19:40:31 +0000
Message-ID: <8800.c121353043@nixpkgs.nixlore.dev>
In-Reply-To: <8800@nixpkgs.nixlore.dev>
References: <8800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8800#issuecomment-121353043
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MasseGuillaume I ran into the same problem. It's because nwjs_12 doesn't have `nwsnapshot` and instead has `nwjc`. I've got it build, but it doesn't run correctly yet. Here is the work in progress: https://github.com/bobvanderlinden/nixpkgs/tree/popcorntime-0.3.8

Edit: I get this as the error when running popcorntime:

```
29626:0714/214041:ERROR:browser_main_loop.cc(170)] Running without the SUID sandbox! See https://code.google.com/p/chromium/wiki/LinuxSUIDSandboxDevelopment for more information on developing with the sandbox on.
[29626:0714/214041:FATAL:udev_loader.cc(36)] Check failed: false. 
ATTENTION: default value of option force_s3tc_enable overridden by environment.
```
