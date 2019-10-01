From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qubes-core-vchan-xen: init at 4.1.2
Date: Tue, 01 Oct 2019 21:37:33 +0000
Message-ID: <70204.rc330287961@nixpkgs.nixlore.dev>
In-Reply-To: <70204.patch.ffa991e7a0ee@nixpkgs.nixlore.dev>
References: <70204@nixpkgs.nixlore.dev> <70204.patch.ffa991e7a0ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70204#discussion_r330287961
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/qubes/qubes-core-vchan-xen/default.nix b/pkgs/applications/qubes/qubes-core-vchan-xen/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    make install DESTDIR=$out PREFIX=/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Libraries required for the higher-level Qubes daemons and tools";
> +    homepage = "https://qubes-os.org";
> +    license = licenses.gpl2Plus;
> +    maintainers = with maintainers {}; [ "0x4A6F" ];

```suggestion
    maintainers = with maintainers; [ "0x4A6F" ];
```
