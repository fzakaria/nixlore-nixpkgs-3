From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Thu, 10 Nov 2016 13:50:02 +0000
Message-ID: <16540.rc87396430@nixpkgs.nixlore.dev>
In-Reply-To: <16540.rc87329119@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev> <16540.rc87329119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#discussion_r87396430
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcbuild/toolchain.nix b/pkgs/development/tools/xcbuild/toolchain.nix
> @@ -0,0 +1,105 @@
> [...]
> +#   asa
> +#   cmpdylib (in cctools)
> +#   ctf_insert (in cctools)
> +#   dwarfdump
> +#   lorder
> +#   rebase
> +#   rpcgen (in developer_cmds)
> +#   what

@matthewbauer the way I see it, once we merge this, we can work on getting a parallel set of "well-built" Apple bootstrap packages using this. Then I (or we) can redo the darwin bootstrap from scratch and figure out how to make this all tie together. I don't expect it'll be too painful, and I'll document the process as we go along. I'm really hoping to automate the generation of bootstrap chains at some point but I'll probably do one more by hand before doing that.
