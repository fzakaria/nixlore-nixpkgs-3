From: "fosskers" <fosskers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.pullImage SHA256 mismatch
Date: Tue, 12 Mar 2019 22:36:45 +0000
Message-ID: <36151.c472207866@nixpkgs.nixlore.dev>
In-Reply-To: <36151@nixpkgs.nixlore.dev>
References: <36151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36151#issuecomment-472207866
X-GitHub-Login: fosskers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just hit this (and fixed after many hours). As @markus1189 and the gang allude to, the key is the following line in [the `pullImage` docs in the Nix manual](https://nixos.org/nixpkgs/manual/#ssec-pkgs-dockerTools-fetchFromRegistry):

> sha256 is the checksum of the **whole fetched image**. This argument is required.
