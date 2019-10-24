From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Thu, 24 Oct 2019 12:29:01 +0000
Message-ID: <53416.rc338543785@nixpkgs.nixlore.dev>
In-Reply-To: <53416.patch.66e784b794b9@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.patch.66e784b794b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r338543785
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/funkwhale.nix b/nixos/modules/services/web-apps/funkwhale.nix
> @@ -0,0 +1,543 @@
> [...]
> +        };
> +
> +        api = {
> +          mediaRoot = mkOption {
> +            type = types.str;
> +            default = "/srv/funkwhale/media";
> +            description = ''
> +              Where media files (such as album covers or audio tracks) should be stored on your system ? Ensure this directory actually exists.

No need to write "Ensure it exists" since you use `tmpfiles.rules` to guarantee that already
