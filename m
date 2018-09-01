From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elasticsearch plugins: don't use lib.version
Date: Sat, 01 Sep 2018 14:17:31 +0000
Message-ID: <45904.rc214514998@nixpkgs.nixlore.dev>
In-Reply-To: <45904.patch.53744fe7dd3c@nixpkgs.nixlore.dev>
References: <45904@nixpkgs.nixlore.dev> <45904.patch.53744fe7dd3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45904#discussion_r214514998
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/elasticsearch/plugins.nix b/pkgs/servers/search/elasticsearch/plugins.nix
> @@ -31,22 +29,22 @@ in {
>        url = "https://github.com/vhyza/elasticsearch-analysis-lemmagen/releases/download/v${version}/${name}-plugin.zip";
>        sha256 = "1m4z05wixjrq4nlbdjyhvprkrwxjym8aba18scmzfn25fhbjgvkz";
>      };
> -    meta = {
> +    meta = with pkgs.lib; {

Isn't `stdenv.lib` normally used? I don't really know the difference, but that seems to be the convention.
