From: "multun" <multun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiny: init at 0.5.1
Date: Fri, 03 Jan 2020 11:03:50 +0000
Message-ID: <76868.rc362773003@nixpkgs.nixlore.dev>
In-Reply-To: <76868.patch.cb132f981f9c@nixpkgs.nixlore.dev>
References: <76868@nixpkgs.nixlore.dev> <76868.patch.cb132f981f9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76868#discussion_r362773003
X-GitHub-Login: multun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/tiny/default.nix b/pkgs/applications/networking/irc/tiny/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  cargoSha256 = "044l68pcm22192n57h0zrgjsfgm820ics9p6ff7axfq2vi0j98fr";
> +
> +  RUSTC_BOOTSTRAP = 1;
> +
> +  nativeBuildInputs = stdenv.lib.optional stdenv.isLinux pkg-config;
> +  buildInputs = stdenv.lib.optionals stdenv.isLinux [ dbus openssl ];
> +
> +  meta = with stdenv.lib; {

there's a `lib` alias at the package scope, you could add `lib` to the parameters and replace `stdenv.lib` by just `lib`. it would make these lines slightly shorter
