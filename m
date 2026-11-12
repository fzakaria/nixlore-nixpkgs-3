From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] portable `argv` construction
Date: Thu, 12 Nov 2026 13:55:02 +0000
Message-ID: <583340.rc4551341174@nixpkgs.nixlore.dev>
In-Reply-To: <583340.patch.9d8655318817@nixpkgs.nixlore.dev>
References: <583340@nixpkgs.nixlore.dev> <583340.patch.9d8655318817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583340#discussion_r4551341174
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261112135502.bXypZweUdO8n71EkneelqqrqMtFqQfFnQaPTR6En7z0@z>

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -2278,6 +2278,106 @@ let
> [...]
> +            let
> +              subdir = dir + "/${name}";
> +            in
> +            tree subdir (if entries.${name} or null == "directory" then builtins.readDir subdir else { })
> +            // {
> +              __functor = _: _: {
> +                imports = [
> +                  (dir + "/${name}.nix")

so this whole thing is kinda filed-pilled, what if this were just all module system basically?
