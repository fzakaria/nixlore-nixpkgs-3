From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add pkgs.nixosTest
Date: Thu, 25 Oct 2018 13:40:20 +0000
Message-ID: <47684.rc228176559@nixpkgs.nixlore.dev>
In-Reply-To: <47684.rc228155091@nixpkgs.nixlore.dev>
References: <47684@nixpkgs.nixlore.dev> <47684.rc228155091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47684#discussion_r228176559
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing.nix b/nixos/lib/testing.nix
> @@ -1,6 +1,6 @@
> -{ system, minimal ? false, config ? {} }:
> +{ system, minimal ? false, config ? {}, pkgs ? import ../.. { inherit system config; }, extraConfigurations ? [] }:

It would break backward compatibility.
