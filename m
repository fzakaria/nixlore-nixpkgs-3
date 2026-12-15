From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {make-tarball.nix,nixos/channel}: group similar files in the tarballs
Date: Tue, 15 Dec 2026 16:38:24 +0000
Message-ID: <599530.rc4933029113@nixpkgs.nixlore.dev>
In-Reply-To: <599530.rc4925823128@nixpkgs.nixlore.dev>
References: <599530@nixpkgs.nixlore.dev> <599530.rc4925823128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599530#discussion_r4933029113
X-GitHub-Login: nim65s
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

ok, thanks :)
maybe a little comment on the function could help then, as this seems not intuitive
