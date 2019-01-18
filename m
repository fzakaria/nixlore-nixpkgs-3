From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using python.withPackages with nixpkgs-overlays does not work
Date: Fri, 18 Jan 2019 16:02:44 +0000
Message-ID: <26487.c455596772@nixpkgs.nixlore.dev>
In-Reply-To: <26487@nixpkgs.nixlore.dev>
References: <26487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26487#issuecomment-455596772
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@knedlsepp add a like to this PR https://github.com/NixOS/nixpkgs/pull/54266 ! With it your problem would look like
```
self: super:
with self.python27.pkgs; {

  _merge_python27 = true;
  python27._merge_pkgs = true;

  # nix-shell -p python.pkgs.my_stuff
  # nix-shell -p 'python.withPackages(ps: [ps.my_stuff])'
  python27.pkgs.my_stuff = buildPythonPackage rec {
    pname = "pyaes";
    version = "1.6.0";
    name = "${pname}-${version}";
    src = fetchPypi {
      inherit pname version;
      sha256 = "0bp9bjqy1n6ij1zb86wz9lqa1dhla8qr1d7w2kxyn7jbj56sbmcw";
    };
  };
}
```
Even more, `nix-env` works out of box:
```
$ nix-env -qaP '*' | grep my_stuff
python27Packages.my_stuff                                        python2.7-pyaes-1.6.0
```
