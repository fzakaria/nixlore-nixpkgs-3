From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s: remove extra buildInputs
Date: Tue, 07 Apr 2020 05:14:03 +0000
Message-ID: <84384.rc404539483@nixpkgs.nixlore.dev>
In-Reply-To: <84384.rc403901214@nixpkgs.nixlore.dev>
References: <84384@nixpkgs.nixlore.dev> <84384.rc403901214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84384#discussion_r404539483
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/default.nix b/pkgs/applications/networking/cluster/k3s/default.nix
> @@ -34,6 +34,7 @@ let
>      url = "https://kubernetes-charts.storage.googleapis.com/traefik-${traefikChartVersion}.tgz";
>      sha256 = "1aqpzgjlvqhil0g3angz94zd4xbl4iq0qmpjcy5aq1xv9qciwdi9";
>    };
> +  pkgMaintainers = [ maintainers.euank ];

Done. My thought process for that was that there really is only one package that matters here (all the intermediate ones are only part of creating the final build), so the set of maintainers for them should always be the same.
