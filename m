From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add libirecovery and idevicerestore
Date: Sun, 14 Apr 2019 00:44:37 +0000
Message-ID: <59427.rc275136806@nixpkgs.nixlore.dev>
In-Reply-To: <59427.rc275135338@nixpkgs.nixlore.dev>
References: <59427@nixpkgs.nixlore.dev> <59427.rc275135338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59427#discussion_r275136806
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/idevicerestore/default.nix b/pkgs/tools/misc/idevicerestore/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +      availability of SHSH blobs from Apple for signing the firmare files.
> +
> +      To restore a device to some firmware, simply run the following:
> +      $ sudo idevicerestore -l
> +
> +      This will download and restore a device to the latest firmware available.
> +    '';
> +    license = licenses.lgpl3;

@worldofpeace  Hmm, the license file https://github.com/libimobiledevice/idevicerestore/blob/8a882038b2b1e022fbd19eaf8bea51006a373c06/COPYING says LGPL v3.

What do we do when files in the upstream projects have different per-file licenses? Also, given that the one you linked says `or (at your option) any later version`, isn't it still accurate to use `license = licenses.lgpl3`?
