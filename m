From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meson produces incorrect rpath for local libraries
Date: Thu, 15 Feb 2018 02:49:33 +0000
Message-ID: <31222.c365811634@nixpkgs.nixlore.dev>
In-Reply-To: <31222@nixpkgs.nixlore.dev>
References: <31222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31222#issuecomment-365811634
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I understand it, the whole `RPATH` issue springs from two different requirements:

- Development – we need to run the program from the build directory.
- Packaging – we need to run the program from Nix store.

For third-party libraries this is fairly straight-forward – we add their locations to the rpath (or link them using absolute path on Darwin) and it will work in both scenarios. Once we want to link against an internal library, however, it will get ugly.

If we do not want to fiddle with environment variables, we will need to use absolute paths for linking. Unfortunately, the package is built in a different location than it is installed to, so we do not have a single path to use.

Instead, we could use origin-relative paths (`$ORIGIN/../libdeja` in figure A) but for most packages, the directory structure of the installed package will be different (`$ORIGIN/../lib` in figure B1 or even `$ORIGIN/../../libdeja/lib` in figure B2), making it as useless as absolute paths.

Obviously, a single path is not enough – we will need to add both paths to `RPATH`. To prevent contamination, we need to replace the dev paths for the packaging ones during during installation.

<table>
<tr>
<td>
```
/build/deja-dup
├── deja-dup
│  └── deja-dup
└── libdeja
   └── libdeja.so
```
Figure A
</td>
<td>
```
/nix/store/deja-dup
├── bin
│  └── deja-dup
└── lib
   └── libdeja.so
```
Figure B1
</td>
<td>
```
/nix/store
├── deja-dup
│  └── bin
│     └── deja-dup
└── libdeja
   └── lib
      └── libdeja.so
```
Figure B2
</td>
</tr>
</table>

This is actually, what meson does except it removes too much – the whole `RPATH` gets nuked instead of just the development paths to the internal libraries. On the other hand, our [current patch](https://github.com/NixOS/nixpkgs/commit/8f95aef531de13e6fffc62a31b4106f745d647ec) removes too little – it does not remove anything at all – and on top of that, it prevents adding the local libraries to `RPATH`.

The ideal patch would remove only the development links and insert the `install_rpath` as vanilla meson does. Are absolute paths a good enough indication of non-development path to be kept?

------

P.S.: On Darwin, there is something similar with `install_name`s which they use in place of `RPATH` (see https://github.com/NixOS/nixpkgs/pull/34445).
