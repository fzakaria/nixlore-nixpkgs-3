From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quantum-espresso, siesta init packages for density functional theory calculations
Date: Thu, 13 Sep 2018 22:31:50 +0000
Message-ID: <46583.rc217554184@nixpkgs.nixlore.dev>
In-Reply-To: <46583@nixpkgs.nixlore.dev>
References: <46583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46583#discussion_r217554184
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/material-science/quantum-espresso/default.nix b/pkgs/applications/science/material-science/quantum-espresso/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  passthru = {
> +    inherit mpi;
> +  };
> +
> +  # configure assumes hardcoded /bin/bash
> +  preConfigure = ''
> +    sed -i 's+#!/bin/bash+#!${bash}/bin/bash+' configure

The nix way would be to use `patchShebangs configure`
