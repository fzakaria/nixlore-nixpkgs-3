From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio service: add additional config options
Date: Sat, 08 Jul 2017 23:48:04 +0000
Message-ID: <27229.rc126292710@nixpkgs.nixlore.dev>
In-Reply-To: <27229.patch.0fb8456b1316@nixpkgs.nixlore.dev>
References: <27229@nixpkgs.nixlore.dev> <27229.patch.0fb8456b1316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27229#discussion_r126292710
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/minio.nix b/nixos/modules/services/web-servers/minio.nix
> @@ -29,6 +29,38 @@ in
>        description = "The config directory, for the access keys and other settings.";
>      };
>  
> +    accessKey = mkOption {
> +      default = "";
> +      type = types.string;

I expect you want `types.str` (`string` has potentially surprising merge semantics & is deprecated).
