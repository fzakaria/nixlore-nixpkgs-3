From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kbfs service: init
Date: Wed, 10 May 2017 05:47:43 +0000
Message-ID: <25610.rc115657693@nixpkgs.nixlore.dev>
In-Reply-To: <25610.rc115610510@nixpkgs.nixlore.dev>
References: <25610@nixpkgs.nixlore.dev> <25610.rc115610510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25610#discussion_r115657693
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/kbfs.nix b/nixos/modules/services/network-filesystems/kbfs.nix
> @@ -0,0 +1,79 @@
> [...]
> +      mountPoint = mkOption {
> +        type = types.str;
> +        default = "/keybase";
> +        example = "/home/user/keybase";
> +        description = "Mountpoint for the Keybase filesystem.";
> +      };
> +
> +      createMountPoint = mkOption {

Sure, I can understand your point. I just figured it might be useful for people who might want more control over the mountpoint's permissions. But if you feel it's unnecessary, I can take that out.
