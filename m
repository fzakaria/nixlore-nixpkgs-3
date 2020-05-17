From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pycuda: bump cudatoolkit dependency, fix boost, fix build
Date: Sun, 17 May 2020 20:02:56 +0000
Message-ID: <88031.rc426299125@nixpkgs.nixlore.dev>
In-Reply-To: <88031.rc426297980@nixpkgs.nixlore.dev>
References: <88031@nixpkgs.nixlore.dev> <88031.rc426297980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88031#discussion_r426299125
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycuda/default.nix b/pkgs/development/python-modules/pycuda/default.nix
> @@ -2,7 +2,6 @@
>  , fetchPypi
>  , fetchFromGitHub
>  , Mako
> -, boost

Ah found the issue, boost_python37 works instead of boost_python, so I guess we have to pass the full python version to the linker now

https://github.com/inducer/pycuda/blob/e8f72360fc56955020680479a753dacc57db722b/aksetup_helper.py#L528
