From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dupeguru: init at 4.0.4
Date: Wed, 11 Dec 2019 23:57:16 +0000
Message-ID: <75054.rc356898196@nixpkgs.nixlore.dev>
In-Reply-To: <75054.rc356860428@nixpkgs.nixlore.dev>
References: <75054@nixpkgs.nixlore.dev> <75054.rc356860428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75054#discussion_r356898196
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dupeguru/default.nix b/pkgs/applications/misc/dupeguru/default.nix
> @@ -0,0 +1,62 @@
> +{stdenv, python, gettext, qt5, fetchFromGitHub}:

The advice about using only one of `pythonXxx` or `pythonXxxPackages` is sound. Otherwise, when user overrides one of them and forgets to override the other one, you would get multiple Pythons.
