From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Thu, 26 Jan 2017 00:03:11 +0000
Message-ID: <16654.c275271832@nixpkgs.nixlore.dev>
In-Reply-To: <16654@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#issuecomment-275271832
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a bunch more fixes to my branch, but have to stop for tonight. Got a bunch of errors, e.g. on switch:

```
cp: cannot create regular file '/var/permissions-wrappers/ping': No such file or directory
chmod: cannot access '/var/permissions-wrappers/ping': No such file or directory
```

When I create that directory by hand and run e.g. su I get:

```
[root@test1:~/nixpkgs/nixos/tests]# /var/permissions-wrappers/su 
could not retreive the capability set for this file
su: /nix/store/fg3847kz4s4h71vz05hpyxp4kvs7izqd-permissions-wrapper.c:214: main: Assertion `!make_caps_ambient(selfPath)' failed.
Aborted
```
