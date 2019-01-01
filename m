From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gping: init at 1.1
Date: Tue, 01 Jan 2019 14:20:05 +0000
Message-ID: <52864.rc244638834@nixpkgs.nixlore.dev>
In-Reply-To: <52864.patch.855d370a2036@nixpkgs.nixlore.dev>
References: <52864@nixpkgs.nixlore.dev> <52864.patch.855d370a2036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52864#discussion_r244638834
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/gping/default.nix b/pkgs/tools/networking/gping/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +pythonPackages.buildPythonApplication rec {
> +  name = "gping-${version}";
> +  version = "1.1";
> +
> +  propagatedBuildInputs = with pythonPackages; [ colorama ];
> +
> +  src = pkgs.fetchurl {

Could you use `fetchPypi`?
