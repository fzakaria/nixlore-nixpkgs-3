From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Sickbeard/Sickgear/Sickrage: Init and module
Date: Thu, 13 Sep 2018 15:06:14 +0000
Message-ID: <46607.rc217420592@nixpkgs.nixlore.dev>
In-Reply-To: <46607.r155127334@nixpkgs.nixlore.dev>
References: <46607@nixpkgs.nixlore.dev> <46607.r155127334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46607#discussion_r217420592
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sickbeard.nix b/nixos/modules/services/networking/sickbeard.nix
> @@ -0,0 +1,79 @@
> [...]
> +  };
> +
> +
> +  ###### implementation
> +
> +  config = mkIf cfg.enable {
> +
> +    users.users.sickbeard = {

In the options you allow the user to specify username but don't act on it. If I wanted to run sickgear as my own user I could not. See the user and group creation from here as an example:

https://github.com/NixOS/nixpkgs/blob/980cbff93c20b5dcd4ac63384db84490f5e07a45/nixos/modules/services/misc/redmine.nix
