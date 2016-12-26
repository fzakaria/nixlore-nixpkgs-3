From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Prometheus exporters
Date: Mon, 26 Dec 2016 08:37:33 +0000
Message-ID: <21422.rc93851595@nixpkgs.nixlore.dev>
In-Reply-To: <21422.patch.56de1e1cc218@nixpkgs.nixlore.dev>
References: <21422@nixpkgs.nixlore.dev> <21422.patch.56de1e1cc218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21422#discussion_r93851595
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/json-exporter.nix b/pkgs/servers/monitoring/prometheus/json-exporter.nix
> @@ -0,0 +1,24 @@
> [...]
> +buildGoPackage rec {
> +  name = "prometheus-json-exporter-${version}";
> +  version = "20160913-${stdenv.lib.strings.substring 0 7 rev}";
> +  rev = "d45e5ebdb08cb734ad7a8683966032af1d91a76c";
> +
> +  goPackagePath = "github.com/kawamuray/prometheus-json-exporter";
> +
> +  src = fetchgit {

`fetchFromGitHub`
