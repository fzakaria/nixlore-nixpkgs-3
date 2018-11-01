From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ansible: Update to latest supported releases
Date: Thu, 01 Nov 2018 21:49:31 +0000
Message-ID: <48082.rc230211334@nixpkgs.nixlore.dev>
In-Reply-To: <48082.patch.a3739a908ce4@nixpkgs.nixlore.dev>
References: <48082@nixpkgs.nixlore.dev> <48082.patch.a3739a908ce4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48082#discussion_r230211334
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ansible-lint/default.nix b/pkgs/development/tools/ansible-lint/default.nix
> @@ -19,6 +19,10 @@ pythonPackages.buildPythonPackage rec {
>      patchShebangs bin/ansible-lint
>    '';
>  
> +   preBuild = ''
> +     export HOME="$TMP"

Why is this needed?
