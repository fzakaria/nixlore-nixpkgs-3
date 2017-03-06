From: "sargon" <sargon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddclient: Make verbose logging deactivatable.
Date: Mon, 06 Mar 2017 18:51:30 +0000
Message-ID: <23559.rc104491286@nixpkgs.nixlore.dev>
In-Reply-To: <23559.rc104446469@nixpkgs.nixlore.dev>
References: <23559@nixpkgs.nixlore.dev> <23559.rc104446469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23559#discussion_r104491286
X-GitHub-Login: sargon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ddclient.nix b/nixos/modules/services/networking/ddclient.nix
> @@ -102,6 +102,22 @@ in
>            Method to determine the IP address to send to the dynamic DNS provider.
>          '';
>        };
> +
> +      verbose = mkOption {
> +        default = true;

I have 15 lines in my log every 20 minutes. And since I am not looking into the logs every day I like to see thinks that break and not thinks that continuously report that everything is fine.
I can understand that during first setup the default behavior should be verbose. Therefore the current declaration sounds sane to me. But aside of that, I just wanted to add new options with this patch and don't change declaration behavior, so thinks stay the same for everybody else.
