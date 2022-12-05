From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: make symlinks that refer to the same output relative
Date: Mon, 05 Dec 2022 18:57:56 +0000
Message-ID: <74253.rc1039969724@nixpkgs.nixlore.dev>
In-Reply-To: <74253.patch.437b024bc1a1@nixpkgs.nixlore.dev>
References: <74253@nixpkgs.nixlore.dev> <74253.patch.437b024bc1a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74253#discussion_r1039969724
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-symlinks-relative.sh b/pkgs/build-support/setup-hooks/make-symlinks-relative.sh
> @@ -0,0 +1,28 @@
> +fixupOutputHooks+=(_makeSymlinksRelative)

wlroots has 
```
wlroots> +++ find /nix/store/3a0xwszw8n5dzzhsgfnilvsqi4hk565s-wlroots-0.15.1-examples -type l -print0
wlroots> find: '/nix/store/3a0xwszw8n5dzzhsgfnilvsqi4hk565s-wlroots-0.15.1-examples': No such file or directory
```

because the examples output is created in postFixup while this hook runs in fixupPhase

if this is changed to `postFixupHooks` then we shouldn't get a error like that in many builds
