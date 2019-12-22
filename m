From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_mercurial:_4.9.1_->_5.2.1_+_python3_?= =?utf-8?q?=F0=9F=9A=80?=
Date: Sun, 22 Dec 2019 09:27:34 +0000
Message-ID: <76126.rc360693190@nixpkgs.nixlore.dev>
In-Reply-To: <76126.patch.7063f6f29ac3@nixpkgs.nixlore.dev>
References: <76126@nixpkgs.nixlore.dev> <76126.patch.7063f6f29ac3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76126#discussion_r360693190
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/tortoisehg/default.nix b/pkgs/applications/version-management/tortoisehg/default.nix
> @@ -1,51 +1,46 @@
> [...]
> -          meta.version = tortoisehgSrc.meta.version;
> -          url = "https://mercurial-scm.org/release/${meta.name}.tar.gz";
> -          sha256 = "1y60hfc8gh4ha9sw650qs7hndqmvbn0qxpmqwpn4q18z5xwm1f19";
> -        };
> -      };
> -
> -in python2Packages.buildPythonApplication {
> +  tortoiseMercurial = mercurial.overrideDerivation (old: {

OverridePythonAttrs
