From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add pkgs.nixosTest
Date: Thu, 25 Oct 2018 12:38:54 +0000
Message-ID: <47684.rc228155091@nixpkgs.nixlore.dev>
In-Reply-To: <47684.patch.cdca66d7e8af@nixpkgs.nixlore.dev>
References: <47684@nixpkgs.nixlore.dev> <47684.patch.cdca66d7e8af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47684#discussion_r228155091
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing.nix b/nixos/lib/testing.nix
> @@ -1,6 +1,6 @@
> -{ system, minimal ? false, config ? {} }:
> +{ system, minimal ? false, config ? {}, pkgs ? import ../.. { inherit system config; }, extraConfigurations ? [] }:

`? import ../.. { inherit system config; },`

We have the same default in the other file already, so I’d say one should go.
