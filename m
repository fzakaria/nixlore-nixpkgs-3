From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NTPSec
Date: Thu, 27 Jun 2019 14:21:50 +0000
Message-ID: <63821.rc298203328@nixpkgs.nixlore.dev>
In-Reply-To: <63821.rc298174568@nixpkgs.nixlore.dev>
References: <63821@nixpkgs.nixlore.dev> <63821.rc298174568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63821#discussion_r298203328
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

I don't think we can use DynamicUsers here. This is not a new module, so it must maintain interoperability with configurations out there. While NTP might seem like it would not need to write anything to disk, it does. So changing the uid now would make NTP unable to read those files.

Also, this would be the first module in nixpkgs to use DynamicUsers.  I don't want to break the mold on my first MR.

To the question if this is necessary, as this is for the gid and not the uid anyway. I believe it to be good hygiene. NTP does write to disk, and under the old configuration those files would be owned by ntp:nogroup. This both does not look good, and grants other unprivileged "nogroup" services extra surface area on files ntp writes.

I have verified that changing the gid for NTP will not break anything as it also owns all the files it is using.
