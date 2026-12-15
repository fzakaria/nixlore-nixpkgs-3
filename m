From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {make-tarball.nix,nixos/channel}: group similar files in the tarballs
Date: Tue, 15 Dec 2026 07:38:10 +0000
Message-ID: <599530.rc4925823128@nixpkgs.nixlore.dev>
In-Reply-To: <599530.patch.a225b13e4876@nixpkgs.nixlore.dev>
References: <599530@nixpkgs.nixlore.dev> <599530.patch.a225b13e4876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599530#discussion_r4925823128
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215073810.KCBlUXXxFKfCB1b6_n-cOfUfXbYG2RY5N4ZygSh3HiY@z>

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

```suggestion
        if os.path.isdir(arg):
            dirs.append(arg)
            for dirpath, dirnames, filenames in os.walk(arg):
                dirs += [os.path.join(dirpath, dirname) for dirname in dirnames]
                files += [os.path.join(dirpath, filename) for filename in filenames]
        else:
            files.append(arg)
```
I don't see the need for a custom `walk` function when the one from the standard library can provide the same result. 
And I guess we can avoid special-casing `.version-suffix` & `.git-revision`
