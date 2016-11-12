From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cjdns: Improving systemd unit description
Date: Sat, 12 Nov 2016 13:42:18 +0000
Message-ID: <20177.rc87692955@nixpkgs.nixlore.dev>
In-Reply-To: <20177.rc87692831@nixpkgs.nixlore.dev>
References: <20177@nixpkgs.nixlore.dev> <20177.rc87692831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20177#discussion_r87692955
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cjdns.nix b/nixos/modules/services/networking/cjdns.nix
> @@ -204,11 +204,28 @@ in
> [...]
> +    systemd.services.cjdns-restart = {
> +      description = "cjdns: restart after resuming from sleep, hibernation, hybrid-sleep and hybrid-suspend; and other failures";
> +      wantedBy = ["sleep.target"];
> +      bindsTo = ["network-online.target"];
> +      after = ["sleep.target" "network-online.target"];
> +
> +      script = 
> +        "

After rethinking I just deleted the -restart service altogether.
