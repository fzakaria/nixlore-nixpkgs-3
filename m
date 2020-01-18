From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinnamon.cjs: init at 4.4.0
Date: Sat, 18 Jan 2020 16:39:56 +0000
Message-ID: <75680.rc368235887@nixpkgs.nixlore.dev>
In-Reply-To: <75680.rc368226675@nixpkgs.nixlore.dev>
References: <75680@nixpkgs.nixlore.dev> <75680.rc368226675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75680#discussion_r368235887
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cjs/default.nix b/pkgs/desktops/cinnamon/cjs/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +      This module contains JavaScript bindings based on gobject-introspection.
> +    '';
> +
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.mkg20001 ];
> +
> +    knownVulnerabilities = [
> +      "The runtime was extracted from Firefox 52, which EOL’d on September 5, 2018."

The engine will only run code from cinnamon's source code or extensions, which are allowed to call commands anyways.
So we aren't lowering security by a lot by whitelisting it.
