From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: init at 0.10.1
Date: Sun, 18 Aug 2019 01:55:47 +0000
Message-ID: <66730.rc314965411@nixpkgs.nixlore.dev>
In-Reply-To: <66730.rc314929797@nixpkgs.nixlore.dev>
References: <66730@nixpkgs.nixlore.dev> <66730.rc314929797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66730#discussion_r314965411
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/starship/default.nix b/pkgs/tools/misc/starship/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchFromGitHub, rustPlatform, openssl, pkgconfig, libiconv, darwin }:

@risicle yes, this is why you often see declarations like this inside `all-packages.nix`:
```
  sit = callPackage ../applications/version-management/sit {
    inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
  };
```

I'm not a `darwin` person, and I haven't ever really looked at the documentation about working with `darwin` in nix, so I'm genuinely asking which is preferred in nixpkgs :man_shrugging:
