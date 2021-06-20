From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Setup hook to make Exec= paths absolute in desktop files
Date: Sun, 20 Jun 2021 15:53:48 +0000
Message-ID: <68035.rc654954684@nixpkgs.nixlore.dev>
In-Reply-To: <68035.patch.835a903ad380@nixpkgs.nixlore.dev>
References: <68035@nixpkgs.nixlore.dev> <68035.patch.835a903ad380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68035#discussion_r654954684
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-desktop-file-exec.sh b/pkgs/build-support/setup-hooks/patch-desktop-file-exec.sh
> @@ -0,0 +1,70 @@
> [...]
> +                \"* | *\\* | *\`* | *\$* )
> +                    echo "Quoted Exec= clause in $desktopFile, skipping";
> +                    continue;;
> +                *)
> +                    # we look in $out/bin and buildInputs
> +                    dirs="${!outputBin}/bin:$HOST_PATH";
> +                    success=;
> +                    IFS=:

Is this a proper reset?
