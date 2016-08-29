From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildbot9 and plugins
Date: Mon, 29 Aug 2016 17:19:01 +0000
Message-ID: <17699.c243190302@nixpkgs.nixlore.dev>
In-Reply-To: <17699@nixpkgs.nixlore.dev>
References: <17699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17699#issuecomment-243190302
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

following the nginx modules pattern for buildbot plugins:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/http/nginx/modules.nix
https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L10384

i think it may make sense to keep plugins as a separate thing, instead of embedding into default.nix, so as to avoid?:

```
let plugins = 
     let buildbot-pkg =
```
