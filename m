From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicale: Fix runtime
Date: Sat, 14 Sep 2019 10:39:42 +0000
Message-ID: <68713.rc324420459@nixpkgs.nixlore.dev>
In-Reply-To: <68713.rc324399210@nixpkgs.nixlore.dev>
References: <68713@nixpkgs.nixlore.dev> <68713.rc324399210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68713#discussion_r324420459
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/radicale/default.nix b/pkgs/servers/radicale/default.nix
> @@ -22,6 +22,7 @@ python3.pkgs.buildPythonApplication rec {
>      vobject
>      python-dateutil
>      passlib
> +    setuptools

Yeah usually that's the case, but here this is apparently needed at runtime, putting it in `nativeBuildInputs` doesn't fix the issue.
