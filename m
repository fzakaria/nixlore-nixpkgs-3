From: "Taneb" <Taneb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.onnx: init at version 1.6.0
Date: Mon, 13 Jan 2020 12:31:43 +0000
Message-ID: <71211.rc365779388@nixpkgs.nixlore.dev>
In-Reply-To: <71211.patch.74d5c7aa312c@nixpkgs.nixlore.dev>
References: <71211@nixpkgs.nixlore.dev> <71211.patch.74d5c7aa312c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71211#discussion_r365779388
X-GitHub-Login: Taneb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onnx/default.nix b/pkgs/development/python-modules/onnx/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  # Remove the unqualified requirement for the typing package for running the
> +  # tests. typing is already required for the installation, where it is
> +  # correctly qualified so as to only be required for sufficiently old Python
> +  # versions.
> +  # This patch has been merged upstream so can be removed upon the next version
> +  # bump.
> +  patches = [ ./no-typing.patch ];

You should use `fetchpatch` from the upstream for patches that aren't nixpkgs-specific.
