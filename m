From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fix firefox sync-server
Date: Mon, 28 Jan 2019 08:17:22 +0000
Message-ID: <54739.rc251312778@nixpkgs.nixlore.dev>
In-Reply-To: <54739.patch.957d0589ad71@nixpkgs.nixlore.dev>
References: <54739@nixpkgs.nixlore.dev> <54739.patch.957d0589ad71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54739#discussion_r251312778
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/syncserver/default.nix b/pkgs/development/python-modules/syncserver/default.nix
> @@ -16,18 +17,26 @@
>  
>  buildPythonPackage rec {

My proposal: Move this out of `python-packages.nix` and use `buildPythonApplication` here. Then, you can use `packageOverrides` to specify the cornice version. In the NixOS module, you'll probably have to use `toPythonModule`.
