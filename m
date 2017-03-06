From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddclient: Make verbose logging deactivatable.
Date: Mon, 06 Mar 2017 17:13:53 +0000
Message-ID: <23559.rc104468661@nixpkgs.nixlore.dev>
In-Reply-To: <23559.rc104446469@nixpkgs.nixlore.dev>
References: <23559@nixpkgs.nixlore.dev> <23559.rc104446469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23559#discussion_r104468661
X-GitHub-Login: rycee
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

I'm inclined to agree that verbose logging can be disabled by default.

I am using ddclient and had a look at the logs though, from what I can see the verbose logs are not actually particularly verbose, basically my journal contains mostly lines like this
```
Mar 06 15:35:15 beta ddclient[1265]: SUCCESS:  XYZ: skipped: IP address was already set to a.b.c.d.
Mar 06 15:45:15 beta ddclient[1265]: SUCCESS:  XYZ: skipped: IP address was already set to a.b.c.d.
```
I.e., one entry every 10 minutes, I assume disabling verbose logging would remove these lines but I don't exactly worry about the volumes :-)
