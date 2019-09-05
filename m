From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Setup hook to make Exec= paths absolute in desktop files
Date: Thu, 05 Sep 2019 20:55:58 +0000
Message-ID: <68035.rc321477270@nixpkgs.nixlore.dev>
In-Reply-To: <68035.patch.9c70182a6887@nixpkgs.nixlore.dev>
References: <68035@nixpkgs.nixlore.dev> <68035.patch.9c70182a6887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68035#discussion_r321477270
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/desktop-files.sh b/pkgs/build-support/setup-hooks/desktop-files.sh
> @@ -0,0 +1,57 @@
> [...]
> +                    echo "Quoted Exec= clause in $desktopFile, skipping";
> +                    continue;;
> +                *\\*)
> +                    echo "Quoted Exec= clause in $desktopFile, skipping";
> +                    continue;;
> +                *)
> +                    # we look in $out/bin and buildInputs
> +                    dirs="${!outputBin}/bin:$HOST_PATH";

:+1:
