From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NTPSec
Date: Fri, 28 Jun 2019 17:43:33 +0000
Message-ID: <63821.rc298689117@nixpkgs.nixlore.dev>
In-Reply-To: <63821.rc298174568@nixpkgs.nixlore.dev>
References: <63821@nixpkgs.nixlore.dev> <63821.rc298174568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63821#discussion_r298689117
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -515,7 +515,7 @@
>        sddm = 175;
>        tss = 176;
>        #memcached = 177; # unused, removed 2018-01-03
> -      #ntp = 179; # unused
> +      ntp = 179;

I have removed the group bits here, which trims down the changes to the module. I am not opposed to switching to `DynamicUser` and making the service unit file much more explicit about what it can and cannot do. However the main goal of this MR is just adding NTPsec.

After it get's merged I'll create a MR for reworking this module a bit. But unlike this change of just adding a package, that change will require significantly more testing.
