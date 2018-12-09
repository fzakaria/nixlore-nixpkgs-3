From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] ungoogled-chromium: init at 70.0.3538.110-1
Date: Sun, 09 Dec 2018 18:27:37 +0000
Message-ID: <51266.rc240047642@nixpkgs.nixlore.dev>
In-Reply-To: <51266.patch.614734b92b3c@nixpkgs.nixlore.dev>
References: <51266@nixpkgs.nixlore.dev> <51266.patch.614734b92b3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51266#discussion_r240047642
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/ungoogled-chromium-bin/default.nix b/pkgs/applications/networking/browsers/ungoogled-chromium-bin/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +in stdenv.mkDerivation rec {
> +    name = "ungoogled-chromium-${version}";
> +    version = "70.0.3538.110";
> +    _url_id = "6oST9BpB92Lcdtj";
> +    pkgrel = "1";
> +
> +    src = fetchurl {
> +        url = "https://cloud.woelkli.com/s/${_url_id}/download";

Are we downloading Arch's prebuilt binary here?
