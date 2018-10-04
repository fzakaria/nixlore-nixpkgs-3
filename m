From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsp-plugins: init at 1.1.4
Date: Thu, 04 Oct 2018 02:05:27 +0000
Message-ID: <47694.rc222519356@nixpkgs.nixlore.dev>
In-Reply-To: <47694.rc222166473@nixpkgs.nixlore.dev>
References: <47694@nixpkgs.nixlore.dev> <47694.rc222166473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47694#discussion_r222519356
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/lsp-plugins/default.nix b/pkgs/applications/audio/lsp-plugins/default.nix
> @@ -0,0 +1,144 @@
> [...]
> +  patchPhase = ''
> +    substituteInPlace Makefile --replace "/usr/lib" "$out/lib"
> +    substituteInPlace ./include/container/jack/main.h --replace "/usr/lib" "$out/lib"
> +    substituteInPlace ./include/container/vst/main.h --replace "/usr/lib" "$out/lib"
> +  '';
> +
> +  buildPhase = "make all && make release";
> +

I have it building tests now, but it looks like these tests are meant to be [ran manually](https://github.com/sadko4u/lsp-plugins/blob/master/README.txt#L235).

Shall I remove the tests all-together, or run them somehow?
