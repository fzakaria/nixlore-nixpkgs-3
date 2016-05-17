From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchzip doesn't like tarballs containing read-only directories
Date: Tue, 17 May 2016 19:42:24 +0000
Message-ID: <15527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15527
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a tar as follows:

``` bash
mkdir -p foo/bar
touch foo/bar/baz
chmod a-w -R foo
tar caf foo.tar foo
```

If I now use `fetchzip` on it:

``` nix
{
  foo = fetchzip {
    url    = "path/to/foo.tar";
    sha256 = "doesntmatter";
  };
}
```

and force `foo`, I get the following error:

```
mv: cannot move '/tmp/nix-build-foo.tar.drv-1/unpack/foo/bar' to '/nix/store/9mch0117jn8vihsymf8gimcif8snv2r4-foo.tar/bar': Permission denied
```

It seems like `fetchzip` should deal with this situation properly.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15527
