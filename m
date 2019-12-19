From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix Python packages nevow and magic-wormhole-mailbox-server
Date: Thu, 19 Dec 2019 21:19:30 +0000
Message-ID: <75899.rc360121778@nixpkgs.nixlore.dev>
In-Reply-To: <75899.rc359598601@nixpkgs.nixlore.dev>
References: <75899@nixpkgs.nixlore.dev> <75899.rc359598601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75899#discussion_r360121778
X-GitHub-Login: rycee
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

Good point. Should be fixed now.
