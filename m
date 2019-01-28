From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fix firefox sync-server
Date: Mon, 28 Jan 2019 15:56:53 +0000
Message-ID: <54739.rc251476463@nixpkgs.nixlore.dev>
In-Reply-To: <54739.rc251312778@nixpkgs.nixlore.dev>
References: <54739@nixpkgs.nixlore.dev> <54739.rc251312778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54739#discussion_r251476463
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/syncserver/default.nix b/pkgs/development/python-modules/syncserver/default.nix
> @@ -16,18 +17,26 @@
>  
>  buildPythonPackage rec {

Syncserver should be called from `all-packages.nix` instead of `python-packages.nix`. We can also keep using `buildPythonPackage` if you add a comment that that's required for running it with paste.
For an example of how to use `packageOverrides`, have a look at `pkgs/servers/home-assistant/appdaemon.nix`.
