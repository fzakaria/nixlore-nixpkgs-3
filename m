From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/system-config-printer: init
Date: Tue, 27 Aug 2019 20:08:31 +0000
Message-ID: <67585.rc318273627@nixpkgs.nixlore.dev>
In-Reply-To: <67585.patch.792444af8402@nixpkgs.nixlore.dev>
References: <67585@nixpkgs.nixlore.dev> <67585.patch.792444af8402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67585#discussion_r318273627
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/system-config-printer.nix b/nixos/modules/programs/system-config-printer.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +
> +  ###### implementation
> +
> +  config = mkIf config.programs.system-config-printer.enable {
> +
> +    environment.systemPackages = [
> +      pkgs.system-config-printer

This wasn't done before, not sure if it's needed.
