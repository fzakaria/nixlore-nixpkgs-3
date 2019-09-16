From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unifi: add test and additional config options [WIP]
Date: Mon, 16 Sep 2019 13:24:10 +0000
Message-ID: <68884.rc324671858@nixpkgs.nixlore.dev>
In-Reply-To: <68884.rc324607586@nixpkgs.nixlore.dev>
References: <68884@nixpkgs.nixlore.dev> <68884.rc324607586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68884#discussion_r324671858
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
> @@ -140,50 +198,70 @@ in
> [...]
> -      "d '${stateDir}/data' 0700 unifi - - -"
> -    ];
> +    systemd.services.unifi-setup = {
> +      description = "UniFi controller daemon - setup";
> +      wantedBy = [ "multi-user.target" ];
> +      before = [ "unifi.service" ];
> +
> +      script = let

We cannot drop the tmpfiles rules. The main unit pulls in the bindmounts which are mounted under /var/lib/unifi, so that directory needs to exist before. I lost about an hour of my life because I couldn't understand why it refused to start with statedirectory.... That actually leads me to another point. Any good ideas on how to document the implementation details? Just comments inside?

As for the ```unifi-setup``` vs using ```preStart```, it's become a pattern I have started using (I'll do an RFC on it) because it gives more flexibility. Once preStart has been set, you cannot add to it from the outside if the service needs to be augmented whereas using a separate -init unit does. Additionally, we should then be pulling in a ```unifi.target```. Anyway, I'll do a separate write-up on my thoughts on this.
