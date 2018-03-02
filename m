From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Py junos eznc
Date: Fri, 02 Mar 2018 14:46:44 +0000
Message-ID: <36215.rc171865371@nixpkgs.nixlore.dev>
In-Reply-To: <36215.patch.1689c3c53f69@nixpkgs.nixlore.dev>
References: <36215@nixpkgs.nixlore.dev> <36215.patch.1689c3c53f69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36215#discussion_r171865371
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/junos-eznc/default.nix b/pkgs/development/python-modules/junos-eznc/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "95a037cdd05618a189517357e46a06886909a18c7923b628c6ac43d5f54b2912";
> +  };
> +
> +  buildInputs = [
> +    scp six pyserial paramiko netaddr ncclient lxml jinja2 pyyaml

Are all those dependencies only needed at build time of the package? All python dependencies that are needed at runtime, should be also in `propagatedBuildInputs`.
