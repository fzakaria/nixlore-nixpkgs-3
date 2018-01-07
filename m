From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micro: init at 1.3.4
Date: Sun, 07 Jan 2018 07:10:17 +0000
Message-ID: <33533.rc160042204@nixpkgs.nixlore.dev>
In-Reply-To: <33533.patch.a25d31375397@nixpkgs.nixlore.dev>
References: <33533@nixpkgs.nixlore.dev> <33533.patch.a25d31375397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33533#discussion_r160042204
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/micro/default.nix b/pkgs/applications/editors/micro/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  buildFlagsArray = [ "-ldflags=" "-X main.Version=${version}" ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://micro-editor.github.io;
> +    description = "Modern and intuitive terminal-based text editor";
> +    license = licenses.mit;
> +    maintainers = with stdenv.lib.maintainers; [ dtzWill ];

you can drop the ```stdenv.lib.``` part here.
