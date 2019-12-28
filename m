From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: add locations option to virtualHosts
Date: Sat, 28 Dec 2019 23:37:15 +0000
Message-ID: <76583.c569459543@nixpkgs.nixlore.dev>
In-Reply-To: <76583@nixpkgs.nixlore.dev>
References: <76583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76583#issuecomment-569459543
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would expect some merging and `mkForce` semantics. `extraConfig` is `lines` so merge by default. `index`, etc... are `nullOr` so I imagine in many cases nothing required as its mostly `extraConfig` you want to modify.

`extraConfig = "Require all granted"` -> `extraConfig = "Require valid-user`, for example.
