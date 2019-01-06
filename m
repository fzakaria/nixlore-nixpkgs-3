From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtscreen: init at 0.3.1
Date: Sun, 06 Jan 2019 02:08:38 +0000
Message-ID: <53472.rc245493931@nixpkgs.nixlore.dev>
In-Reply-To: <53472.patch.712f5f9dafe1@nixpkgs.nixlore.dev>
References: <53472@nixpkgs.nixlore.dev> <53472.patch.712f5f9dafe1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53472#discussion_r245493931
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/virtscreen/default.nix b/pkgs/tools/admin/virtscreen/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, python3Packages, fetchFromGitHub, x11vnc , libGL }:

Because of https://github.com/NixOS/nixpkgs/pull/53472#discussion_r245493779 you'll need to remove `python3Packages` and add `buildPythonApplication pyqt5 netifaces quamash` here.
