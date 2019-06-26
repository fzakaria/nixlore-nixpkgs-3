From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amiri: init at 0.111
Date: Wed, 26 Jun 2019 10:51:27 +0000
Message-ID: <63801.rc297603004@nixpkgs.nixlore.dev>
In-Reply-To: <63801.patch.85109b92cded@nixpkgs.nixlore.dev>
References: <63801@nixpkgs.nixlore.dev> <63801.patch.85109b92cded@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63801#discussion_r297603004
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/amiri/default.nix b/pkgs/data/fonts/amiri/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  postFetch = ''
> +    unzip $downloadedFile
> +    install -m444 -Dt $out/share/fonts/truetype ${name}/*.ttf
> +    install -m444 -Dt $out/share/doc/${name}    ${name}/{*.txt,*.pdf}
> +  '';
> +
> +  sha256 = "1w3a5na4mazspwy8j2hvpjha10sgd287kamm51p49jcr90cvwbdr";

Could you please put the `sha256` line directly under the `url` line. That increases the readability a bit.
