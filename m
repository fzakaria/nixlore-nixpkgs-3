From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] img2pdf init at 0.3.1
Date: Thu, 09 Aug 2018 20:09:57 +0000
Message-ID: <44833.rc209062565@nixpkgs.nixlore.dev>
In-Reply-To: <44833.patch.363173e14a2a@nixpkgs.nixlore.dev>
References: <44833@nixpkgs.nixlore.dev> <44833.patch.363173e14a2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44833#discussion_r209062565
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/img2pdf/default.nix b/pkgs/applications/misc/img2pdf/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, buildPythonApplication, fetchPypi, python3Packages }:

`{ stdenv, python3Packages }` is sufficient. You can access the others as `python3Packages.fetchPypi` and `python3Packages.buildPythonApplication`.
