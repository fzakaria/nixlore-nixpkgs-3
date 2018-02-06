From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonnet: Init at 2.3.0
Date: Tue, 06 Feb 2018 08:50:34 +0000
Message-ID: <34647.rc166221459@nixpkgs.nixlore.dev>
In-Reply-To: <34647.r94260847@nixpkgs.nixlore.dev>
References: <34647@nixpkgs.nixlore.dev> <34647.r94260847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34647#discussion_r166221459
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythonnet_remove_nuget_install_step.patch b/pkgs/development/python-modules/pythonnet_remove_nuget_install_step.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/setup.py
> ++++ b/setup.py
> +@@ -136,7 +136,7 @@ class BuildExtPythonnet(build_ext.build_ext):
> +             return build_ext.build_ext.build_extension(self, ext)
> + 
> +         # install packages using nuget
> +-        self._install_packages()
> ++        #self._install_packages()

This patch is so simple that it is probably wiser to use `sed` or `substituteInPlace`.
