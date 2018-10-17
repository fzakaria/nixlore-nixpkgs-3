From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gsignond: init at 1.0.7
Date: Wed, 17 Oct 2018 19:30:15 +0000
Message-ID: <43133.rc226065669@nixpkgs.nixlore.dev>
In-Reply-To: <43133.rc225686853@nixpkgs.nixlore.dev>
References: <43133@nixpkgs.nixlore.dev> <43133.rc225686853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43133#discussion_r226065669
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsignon-glib/default.nix b/pkgs/development/libraries/libsignon-glib/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  patches = [
> +    # See -> https://gitlab.com/accounts-sso/libsignon-glib/merge_requests/20
> +    (fetchpatch {
> +      url = "https://gitlab.com/jtojnar/libsignon-glib/commit/deb73f9844b8f43e2e1b315e8495b6db752b3c4e.patch";
> +      sha256 = "1qv0rnmkcli8gz0nh9y4rircqlap730a94w17b8b555nz0z38iyh";
> +    })
> +    # Add option to specify path to pygobject override directory
> +    ./override-dir.patch

Did this before I thought to MR it here https://gitlab.com/accounts-sso/libsignon-glib/merge_requests/19.
I'll probably just update it when it gets merged. (most likely soon)
