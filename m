From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicale: Fix runtime
Date: Fri, 13 Sep 2019 23:39:57 +0000
Message-ID: <68713.rc324399210@nixpkgs.nixlore.dev>
In-Reply-To: <68713.patch.b7f54d4ffac9@nixpkgs.nixlore.dev>
References: <68713@nixpkgs.nixlore.dev> <68713.patch.b7f54d4ffac9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68713#discussion_r324399210
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/radicale/default.nix b/pkgs/servers/radicale/default.nix
> @@ -22,6 +22,7 @@ python3.pkgs.buildPythonApplication rec {
>      vobject
>      python-dateutil
>      passlib
> +    setuptools

this should be in nativeBuildInputs (setuptools is only needed during initial build, think similar to cmake)
