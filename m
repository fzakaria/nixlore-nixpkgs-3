From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s: remove extra buildInputs
Date: Mon, 06 Apr 2020 08:06:21 +0000
Message-ID: <84384.rc403901214@nixpkgs.nixlore.dev>
In-Reply-To: <84384.patch.617fa430d766@nixpkgs.nixlore.dev>
References: <84384@nixpkgs.nixlore.dev> <84384.patch.617fa430d766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84384#discussion_r403901214
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/default.nix b/pkgs/applications/networking/cluster/k3s/default.nix
> @@ -34,6 +34,7 @@ let
>      url = "https://kubernetes-charts.storage.googleapis.com/traefik-${traefikChartVersion}.tgz";
>      sha256 = "1aqpzgjlvqhil0g3angz94zd4xbl4iq0qmpjcy5aq1xv9qciwdi9";
>    };
> +  pkgMaintainers = [ maintainers.euank ];

please don't move this up here - it doesn't save us a single line, and people might want to step up maintaining individual packages from below.
