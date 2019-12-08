From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cinnamon.xapps: init at 1.6.8
Date: Sun, 08 Dec 2019 00:11:19 +0000
Message-ID: <75138.rc355151134@nixpkgs.nixlore.dev>
In-Reply-To: <75138.rc355109128@nixpkgs.nixlore.dev>
References: <75138@nixpkgs.nixlore.dev> <75138.rc355109128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75138#discussion_r355151134
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/xapps/default.nix b/pkgs/desktops/cinnamon/xapps/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "linuxmint";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "08c8j7wv56zf8mfgjfhd0wc1bbrw0dj1lmlawvsxwfajnnyjsm0d";
> +  };
> +
> +  NIX_CFLAGS_COMPILE = [ "-I${glib.dev}/include/gio-unix-2.0" ]; # TODO: https://github.com/NixOS/nixpkgs/issues/36468

I am not certain this is more future proof – it does not carry out semantic difference and it only silently falls back to `out`, it does not even respect output redirection. We would need something like `getInclude = pkg: if pkg ? outputInclude then pkg.${pkg.outputInclude} else pkg.include or getDev pkg`.
