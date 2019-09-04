From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Setup hook to make Exec= paths absolute in desktop files
Date: Wed, 04 Sep 2019 21:41:39 +0000
Message-ID: <68035.rc320988352@nixpkgs.nixlore.dev>
In-Reply-To: <68035.rc320694011@nixpkgs.nixlore.dev>
References: <68035@nixpkgs.nixlore.dev> <68035.rc320694011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68035#discussion_r320988352
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/desktop-files.sh b/pkgs/build-support/setup-hooks/desktop-files.sh
> @@ -0,0 +1,56 @@
> [...]
> +                            echo "Fixing Exec=$execname to Exec=$absolute in $desktopFile"
> +                            substituteInPlace "$desktopFile" --replace "$line" "${line/$execname/$absolute}"
> +                            success=1;
> +                            break;
> +                        fi;
> +                    done
> +                    if [[ -z $success ]]; then
> +                        echo "Warning: $desktopFile has Exec=$execname which is not found in $dirs or is not executable.";

done
