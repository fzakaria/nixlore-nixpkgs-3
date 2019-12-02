From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncserver: remove pkgs/module/dependencies
Date: Mon, 02 Dec 2019 05:34:28 +0000
Message-ID: <74725.rc352426457@nixpkgs.nixlore.dev>
In-Reply-To: <74725.patch.21bd63e8338d@nixpkgs.nixlore.dev>
References: <74725@nixpkgs.nixlore.dev> <74725.patch.21bd63e8338d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74725#discussion_r352426457
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
> @@ -82,6 +82,8 @@ with lib;
>      # rmilter/rspamd
>      (mkRemovedOptionModule [ "services" "rmilter" ] "Use services.rspamd.* instead to set up milter service")
>  
> +    (mkRemovedOptionModule [ "services" "firefox" "syncserver" ] "Syncserver uses out-dated python2 libraries. Upstream works on new Rust implementation")

I think, this one is still wrong.
