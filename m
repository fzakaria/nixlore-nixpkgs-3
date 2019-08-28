From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcc: init at 5.5.1
Date: Wed, 28 Aug 2019 22:47:39 +0000
Message-ID: <67617.rc318823833@nixpkgs.nixlore.dev>
In-Reply-To: <67617.rc318823113@nixpkgs.nixlore.dev>
References: <67617@nixpkgs.nixlore.dev> <67617.rc318823113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67617#discussion_r318823833
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/kcc/default.nix b/pkgs/applications/graphics/kcc/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, mkDerivationWith, wrapQtAppsHook, python3Packages, p7zip, p7zipSupport ? true

Also maybe use something like `archiveSupport` or `cbxSupport` instead of `p7zipSupport`. The software used for creating those files should be just an implementation detail.
