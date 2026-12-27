From: "flandweber" <flandweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Prometheus-borgmatic-exporter: bump package and add myself as maintainer
Date: Sun, 27 Dec 2026 21:15:10 +0000
Message-ID: <608222.rc5068510588@nixpkgs.nixlore.dev>
In-Reply-To: <608222.patch.414c57d2b64c@nixpkgs.nixlore.dev>
References: <608222@nixpkgs.nixlore.dev> <608222.patch.414c57d2b64c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608222#discussion_r5068510588
X-GitHub-Login: flandweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227211510.LE9UnJvD98T5R8E-gYmMrtZX8SrkWKSSgpNZR_wKVns@z>

> diff --git a/pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix b/pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix
> @@ -7,15 +7,15 @@
>  }:
>  
>  python3Packages.buildPythonApplication (finalAttrs: {
> -  pname = "prometheus-borgmatic-exporter";

From my understanding changing this also changes the attribute `name` to `borgmatic-exporter`, which cannot be (https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md).

Although uncertain, I think the right way to handle this is adding `name = "prometheus-borgmatic-exporter"` above this line.
