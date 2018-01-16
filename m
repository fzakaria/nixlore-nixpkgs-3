From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [RFC] get lua support closer to python
Date: Tue, 16 Jan 2018 12:40:30 +0000
Message-ID: <33903.rc161744801@nixpkgs.nixlore.dev>
In-Reply-To: <33903.rc161688603@nixpkgs.nixlore.dev>
References: <33903@nixpkgs.nixlore.dev> <33903.rc161688603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33903#discussion_r161744801
X-GitHub-Login: teto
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

copy pasted from https://github.com/NixOS/nixpkgs/blob/222f905fd9042f80d4cdef65bb7d2801fdb63429/pkgs/development/interpreters/python/wrapper.nix#L23. According to man, the condition is entered only if $out/bin is a symlink. Not sure we need that.
