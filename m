From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix Python packages nevow and magic-wormhole-mailbox-server
Date: Wed, 18 Dec 2019 22:21:30 +0000
Message-ID: <75899.rc359598601@nixpkgs.nixlore.dev>
In-Reply-To: <75899.patch.a4ba117fb9fd@nixpkgs.nixlore.dev>
References: <75899@nixpkgs.nixlore.dev> <75899.patch.a4ba117fb9fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75899#discussion_r359598601
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nevow/default.nix b/pkgs/development/python-modules/nevow/default.nix
> @@ -10,6 +10,14 @@ buildPythonPackage rec {
>      sha256 = "2299a0d2a0c1312040705599d5d571acfea74df82b968c0b9264f6f45266cf6e";
>    };
>  
> +  patches = [
> +    # Fix builds against recent Twisted.
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/twisted/nevow/pull/109.patch";

please use the commit patch url
```suggestion
      url = "https://github.com/twisted/nevow/commit/f1b366f1a73009b6a1df12fa6f4dc464c564c944.patch";
```
