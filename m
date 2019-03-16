From: "livnev" <livnev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dead link in emacs w3m from melpa
Date: Sat, 16 Mar 2019 10:06:14 +0000
Message-ID: <57747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57747
X-GitHub-Login: livnev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The link https://github.com/emacsorphanage/w3m/archive/f392ad9864d3ec30e8b8151bdbd714f51be21bf3.tar.gz is dead because `w3m` seems to be gone from emacsorphanage. The offending derivation is in `melpa-generated`:

```
    w3m = callPackage ({ fetchFromGitHub
                       , fetchurl
                       , lib
                       , melpaBuild }:
      melpaBuild {
        pname = "w3m";
        ename = "w3m";
        version = "20181022.155";
        src = fetchFromGitHub {
          owner = "emacsorphanage";
          repo = "w3m";
          rev = "f392ad9864d3ec30e8b8151bdbd714f51be21bf3";
          sha256 = "03pjc431ql4kxdspa991d4aagb110qmqm604mq0fhvvhflc36fz8";
        };
        recipe = fetchurl {
          url = "https://raw.githubusercontent.com/milkypostman/melpa/30de78c9cf83de30093a5647976eeaf552d4b2cb/recipes/w3m";
          sha256 = "0a4jql7ky62ickccbr2xnyggix5wf726d4pfz7mi3yxlw6i8m79s";
          name = "recipe";
        };
        packageRequires = [];
        meta = {
          homepage = "https://melpa.org/#/w3m";
          license = lib.licenses.free;
        };
      }) {};
```

### Steps to reproduce

```
these derivations will be built:
  /nix/store/rvp6swkmz2kxvrzyy7hgz7zd5ssnys7v-source.drv
  /nix/store/a10nl0jnqm2dc0gl7jh2b42f4lddnbaa-emacs-w3m-20181022.155.drv
  /nix/store/41zfph5clxfj0yaidrwx7frb6dyw4c76-emacs-packages-deps.drv
  /nix/store/ycfiy8dwd27by7y86w8qm2iqnwwgl48g-emacs-with-packages-26.1.drv
  /nix/store/5krwq5icr4blmd2x9rn30d3ksjc08ab0-emacs.drv
  /nix/store/rkd6pla243xw953vcvzq3h3576h7b63z-emacs.drv
  /nix/store/zjn0sgrwl35jd45wxaqrrkpgvigcygal-lev-local-packages.drv
these paths will be fetched (2.92 MiB download, 12.03 MiB unpacked):
  /nix/store/45mdrhpmdpfnz4ijxaqgjpd7lp16iynn-libid3tag-0.15.1b
  /nix/store/7cv1dlcz3d0b9gmfl895ka5vb9mcz2m0-gpm-1.20.7
  /nix/store/8xs0sd3b2yvzs60djsa6pfznp8vf6p7r-imlib2-1.5.1
  /nix/store/a4ms2kwsxwvz35kmlc9hvvxzgv8iq5w0-man-db-2.7.5
  /nix/store/jjmb5xvivp4sjbf85i13i19bhlyb0r87-libpipeline-1.5.0
  /nix/store/mz3wgii4y8dc1ii7ac75r1m7l3vmhlyk-groff-1.22.3
  /nix/store/w8889bvxncyasq8qq0gsix2phpkkmxpq-w3m-0.5.3+git20180125
copying path '/nix/store/7cv1dlcz3d0b9gmfl895ka5vb9mcz2m0-gpm-1.20.7' from 'https://cache.nixos.org'...
copying path '/nix/store/mz3wgii4y8dc1ii7ac75r1m7l3vmhlyk-groff-1.22.3' from 'https://cache.nixos.org'...
copying path '/nix/store/45mdrhpmdpfnz4ijxaqgjpd7lp16iynn-libid3tag-0.15.1b' from 'https://cache.nixos.org'...
copying path '/nix/store/jjmb5xvivp4sjbf85i13i19bhlyb0r87-libpipeline-1.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/8xs0sd3b2yvzs60djsa6pfznp8vf6p7r-imlib2-1.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/a4ms2kwsxwvz35kmlc9hvvxzgv8iq5w0-man-db-2.7.5' from 'https://cache.nixos.org'...
building '/nix/store/rvp6swkmz2kxvrzyy7hgz7zd5ssnys7v-source.drv'...

trying https://github.com/emacsorphanage/w3m/archive/f392ad9864d3ec30e8b8151bdbd714f51be21bf3.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download source from any mirror
builder for '/nix/store/rvp6swkmz2kxvrzyy7hgz7zd5ssnys7v-source.drv' failed with exit code 1
cannot build derivation '/nix/store/a10nl0jnqm2dc0gl7jh2b42f4lddnbaa-emacs-w3m-20181022.155.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ycfiy8dwd27by7y86w8qm2iqnwwgl48g-emacs-with-packages-26.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rkd6pla243xw953vcvzq3h3576h7b63z-emacs.drv': 1 dependencies couldn't be built
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.0-3-amd64, Debian GNU/Linux, noversion`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(lev): `"nixpkgs-19.09pre172680.92ec809473e"`
 - nixpkgs: `/home/lev/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57747
