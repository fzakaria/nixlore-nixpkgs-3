From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-9p: init
Date: Sat, 21 Dec 2019 00:31:34 +0000
Message-ID: <76117.rc360615194@nixpkgs.nixlore.dev>
In-Reply-To: <76117.r335574942@nixpkgs.nixlore.dev>
References: <76117@nixpkgs.nixlore.dev> <76117.r335574942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76117#discussion_r360615194
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/rust-9p/default.nix b/pkgs/servers/rust-9p/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "9P2000.L server implementation in Rust";
> +    homepage = "https://github.com/pfpacket/rust-9p";
> +    license = with licenses; [ bsd3 ];
> +    maintainers = with maintainers; [ raskin ];
> +
> +    # macOS build fails: https://github.com/pfpacket/rust-9p/issues/7
> +    platforms = with platforms; linux;

There’s nothing that makes macOS intrinsically unsupported, so I think this should be

```suggestion
    platforms = platforms.unix;
```
