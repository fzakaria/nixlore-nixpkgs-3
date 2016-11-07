From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tpacpi-bat: init at 3.0
Date: Mon, 07 Nov 2016 06:02:53 +0000
Message-ID: <20213.rc86717077@nixpkgs.nixlore.dev>
In-Reply-To: <20213.patch.f8b1b2f7a646@nixpkgs.nixlore.dev>
References: <20213@nixpkgs.nixlore.dev> <20213.patch.f8b1b2f7a646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20213#discussion_r86717077
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tpacpi-bat/default.nix b/pkgs/os-specific/linux/tpacpi-bat/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchgit, perl, kmod, acpi_call, coreutils }:

`acpi_call` & `coreutils` are not used below. Just drop them.

The `acpi_call`  module is a runtime dependency but that has to be specified in the NixOS configuration.
