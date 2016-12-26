From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Prometheus exporters
Date: Mon, 26 Dec 2016 08:28:20 +0000
Message-ID: <21422.rc93851103@nixpkgs.nixlore.dev>
In-Reply-To: <21422.patch.23c6b55ced9e@nixpkgs.nixlore.dev>
References: <21422@nixpkgs.nixlore.dev> <21422.patch.23c6b55ced9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21422#discussion_r93851103
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/varnish-exporter.nix b/pkgs/servers/monitoring/prometheus/varnish-exporter.nix
> @@ -0,0 +1,24 @@
> [...]
> +buildGoPackage rec {
> +  name = "prometheus_varnish_exporter-${version}";
> +  version = "20161126-${stdenv.lib.strings.substring 0 7 rev}";
> +  rev = "218cffa79f9b56de6a21a9244d74bdc2ec089473";
> +
> +  goPackagePath = "github.com/jonnenauha/prometheus_varnish_exporter";
> +
> +  src = fetchgit {

fetchFromGitHub is preferred here.
