From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {make-tarball.nix,nixos/channel}: group similar files in the tarballs
Date: Tue, 15 Dec 2026 07:19:02 +0000
Message-ID: <599530.rc4925654231@nixpkgs.nixlore.dev>
In-Reply-To: <599530.patch.a225b13e4876@nixpkgs.nixlore.dev>
References: <599530@nixpkgs.nixlore.dev> <599530.patch.a225b13e4876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599530#discussion_r4925654231
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215071902.DDciTz-kLZLIfnMesYZ0lw8jg5NSjhMq3d9hQ05Hhng@z>

> diff --git a/pkgs/top-level/tarball-file-list.py b/pkgs/top-level/tarball-file-list.py
> @@ -0,0 +1,48 @@
> [...]
> +
> +
> +def file_key(path: str) -> tuple[bool, str, str, str]:
> +    name = os.path.basename(path)
> +    ext = os.path.splitext(name)[1]
> +    if ext == ".nix":
> +        return (True, "", "", path)
> +    return (False, ext, name, path)

```suggestion
def file_key(path: str) -> tuple[int, str, str, str]:
    name = os.path.basename(path)
    ext = os.path.splitext(name)[1]
    if ext == ".nix":
        return (1, "", "", path)
    return (0, ext, name, path)
```

ordering numbers feels easier to read than ordering bools to me
