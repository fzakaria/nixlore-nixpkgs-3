From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enlightenment: remove bashism from patch
Date: Fri, 11 May 2018 10:03:36 +0000
Message-ID: <40311.c388320388@nixpkgs.nixlore.dev>
In-Reply-To: <40311@nixpkgs.nixlore.dev>
References: <40311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40311#issuecomment-388320388
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


```
$ cat e-wrappers.nix 
# Wrappers for programs installed by enlightenment that should be setuid
{
  security.wrappers = {
    "enlightenment_backlight.orig".source = "/nix/store/9v8fya58vknqm321w9wq0a0hb6c3q82n-enlightenment-0.22.3/lib/enlightenment/utils/enlightenment_backlight.orig";
    "enlightenment_sys.orig".source = "/nix/store/9v8fya58vknqm321w9wq0a0hb6c3q82n-enlightenment-0.22.3/lib/enlightenment/utils/enlightenment_sys.orig";
...
```

I don't understand why the wrappers created in `/run/wrappers/bin/` are suffixed `*.orig`. 
Is this correct?
