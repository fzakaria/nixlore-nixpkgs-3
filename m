From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krb5: Add patches to fix build with musl on 1.18
Date: Wed, 01 Apr 2020 23:39:29 +0000
Message-ID: <83906.rc401971742@nixpkgs.nixlore.dev>
In-Reply-To: <83906.rc401878391@nixpkgs.nixlore.dev>
References: <83906@nixpkgs.nixlore.dev> <83906.rc401878391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83906#discussion_r401971742
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kerberos/krb5.nix b/pkgs/development/libraries/kerberos/krb5.nix
> @@ -14,14 +14,23 @@ in
> [...]
>      sha256 = "121c5xsy3x0i4wdkrpw62yhvji6virbh6n30ypazkp0isws3k4bk";
>    };
>  
> +  patches = optionals stdenv.hostPlatform.isMusl [
> +    # TODO: Remove with next release > 1.18
> +    # Patches to fix musl build with 1.18.
> +    # Not using `fetchpatch` for these for now to avoid infinite recursion
> +    # errors in downstream projects (unclear if it's a nixpkgs issue so far).

Actually it's part of fetchurl definition here:

https://github.com/NixOS/nixpkgs/blob/cab6b019b17881f42f618dcc9fce9341f1a6df81/pkgs/top-level/all-packages.nix#L315-L363
