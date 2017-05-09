From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kbfs service: init
Date: Tue, 09 May 2017 21:52:18 +0000
Message-ID: <25610.rc115611749@nixpkgs.nixlore.dev>
In-Reply-To: <25610.rc115610510@nixpkgs.nixlore.dev>
References: <25610@nixpkgs.nixlore.dev> <25610.rc115610510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25610#discussion_r115611749
X-GitHub-Login: Mic92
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

In other words, I don't think this needs to be an option. If the directory exists, everything is ok. If not, `mkdir` will fail with an error message.
