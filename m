From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 17 Jan 2019 06:37:49 +0000
Message-ID: <48637.rc248553061@nixpkgs.nixlore.dev>
In-Reply-To: <48637.patch.4fbecf4728f1@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.patch.4fbecf4728f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r248553061
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/tumbler.nix b/nixos/modules/services/desktops/tumbler.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +
> +  ###### implementation
> +
> +  config = mkIf cfg.enable {
> +
> +    environment.systemPackages = [
> +      tumbler

There are plug-ins in `/lib/tumbler-1/plugins` but those would not really be looked for and some kind of config file in `/etc/xdg/tumbler`, not sure if that will even get linked.
