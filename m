From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [RFC] get lua support closer to python
Date: Tue, 16 Jan 2018 08:41:40 +0000
Message-ID: <33903.rc161688603@nixpkgs.nixlore.dev>
In-Reply-To: <33903.patch.1f026636ff6f@nixpkgs.nixlore.dev>
References: <33903@nixpkgs.nixlore.dev> <33903.patch.1f026636ff6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33903#discussion_r161688603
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

How is the semantic different from using `rm` here?
