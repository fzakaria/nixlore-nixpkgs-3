From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hubstaff: init at 1.2.14
Date: Wed, 13 Sep 2017 22:37:13 +0000
Message-ID: <28873.rc138757716@nixpkgs.nixlore.dev>
In-Reply-To: <28873.patch.07e2460afd4b@nixpkgs.nixlore.dev>
References: <28873@nixpkgs.nixlore.dev> <28873.patch.07e2460afd4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28873#discussion_r138757716
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hubstaff/default.nix b/pkgs/applications/misc/hubstaff/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  unpackCmd = ''
> +    # MojoSetups have a ZIP file at the end. ZIP’s magic string is
> +    # most often PK\x03\x04. This *should* work for future updates,
> +    # but feel free to come up with something more reasonable.
> +    dataZipOffset=$(grep --max-count=1 --byte-offset --only-matching --text $'PK\x03\x04' $curSrc | cut -d: -f1)
> +    dd bs=$dataZipOffset skip=1 if=$curSrc of=data.zip 2>/dev/null
> +    unzip -q data.zip "data/*"

`7z` could maybe also unpack this without any special arguments.
