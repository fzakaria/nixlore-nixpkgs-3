From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [RFC] get lua support closer to python
Date: Thu, 18 Jan 2018 13:47:49 +0000
Message-ID: <33903.rc162345615@nixpkgs.nixlore.dev>
In-Reply-To: <33903.rc161688603@nixpkgs.nixlore.dev>
References: <33903@nixpkgs.nixlore.dev> <33903.rc161688603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33903#discussion_r162345615
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/wrapper.nix b/pkgs/development/interpreters/lua-5/wrapper.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +      . "${makeWrapper}/nix-support/setup-hook"
> +
> +      # get access to lua functions
> +      . ${lua}/nix-support/setup-hook
> +
> +      if [ -L "$out/bin" ]; then
> +          unlink "$out/bin"

@teto I don't think we have that problem yet in Lua.
