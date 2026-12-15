From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {make-tarball.nix,nixos/channel}: group similar files in the tarballs
Date: Tue, 15 Dec 2026 14:00:26 +0000
Message-ID: <599530.rc4930587303@nixpkgs.nixlore.dev>
In-Reply-To: <599530.rc4925823128@nixpkgs.nixlore.dev>
References: <599530@nixpkgs.nixlore.dev> <599530.rc4925823128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599530#discussion_r4930587303
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/tarball-file-list.py b/pkgs/top-level/tarball-file-list.py
> @@ -0,0 +1,48 @@
> [...]
> +    return (False, ext, name, path)
> +
> +
> +def main() -> None:
> +    dirs: list[str] = []
> +    files: list[str] = []
> +    for arg in sys.argv[1:]:
> +        walk(arg, dirs, files)

`os.walk()` doesn't handle symlinks to directories -- the issue is [this](https://github.com/Skyb0rg007/nixpkgs/blob/8499084dffab4a5fade539b771222840754e4e2b/nixos/lib/make-channel.nix#L34) symlink. But I can handle that within an `os.walk()` loop.
