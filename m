From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: add multiple dependencies
Date: Thu, 01 Mar 2018 07:56:45 +0000
Message-ID: <36108.rc171483684@nixpkgs.nixlore.dev>
In-Reply-To: <36108.patch.0bb55edb3ade@nixpkgs.nixlore.dev>
References: <36108@nixpkgs.nixlore.dev> <36108.patch.0bb55edb3ade@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36108#discussion_r171483684
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deluge-client/default.nix b/pkgs/development/python-modules/deluge-client/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  version = "1.2.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "048zfidv08sr4hivdd3xxf1pywhqbnszj5qcn51h2f4y1588fhpf";
> +  };
> +
> +  # it will try to connect to a running instance

Maybe we could start one in `preCheck`?
