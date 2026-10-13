From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: add check for invalid configuration
Date: Tue, 13 Oct 2026 01:16:06 +0000
Message-ID: <546421.rc4253786291@nixpkgs.nixlore.dev>
In-Reply-To: <546421.patch.d41c43b01de1@nixpkgs.nixlore.dev>
References: <546421@nixpkgs.nixlore.dev> <546421.patch.d41c43b01de1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546421#discussion_r4253786291
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261013011606.4Km7zkgHNLqLORb7v2KBl84GWpL4efnk3F-aSECqjZc@z>

> diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
> @@ -153,6 +157,34 @@ in
> [...]
> +              check_path () {
> +                for path in $1/*.conf; do
> +                  ${lib.getExe' pkgs.libxml2 "xmllint"} -noout "$path" \
> +                    || (echo "d-bus check failed due to invalid XML" && exit 1)
> +                done
> +              }
> +
> +              pkg="${path}"

I think `types.path` can be anything that [can be coerced to a string](https://github.com/NixOS/nixpkgs/blob/3a99a31be6db27c2a9d0be23194e4802199ea163/lib/types.nix#L947), therefore a `toString` should be added here.
