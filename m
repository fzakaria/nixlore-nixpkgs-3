From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zodb: fix compatibility with transaction 3.0
Date: Fri, 24 Jan 2020 21:55:35 +0000
Message-ID: <78443.rc370860007@nixpkgs.nixlore.dev>
In-Reply-To: <78443.rc370859154@nixpkgs.nixlore.dev>
References: <78443@nixpkgs.nixlore.dev> <78443.rc370859154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78443#discussion_r370860007
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zodb/default.nix b/pkgs/development/python-modules/zodb/default.nix
> @@ -23,6 +24,14 @@ buildPythonPackage rec {
>        sha256 = "20155942fa326e89ad8544225bafd74237af332ce9d7c7105a22318fe8269666";
>      };
>  
> +    patches = [
> +      # Compatibility with transaction v3.0
> +      (fetchpatch {
> +        url = "https://github.com/zopefoundation/ZODB/commit/0adcc6877f690186c97cc5da7e13788946d5e0df.patch";
> +        sha256 = "122d6wkzgni704mifvgl1qzv353a6l6irlizhjkhmfqhpa05l3nh";

Ah, my bad, and using nix-prefetch-url hid the issue locally. Fixed.
