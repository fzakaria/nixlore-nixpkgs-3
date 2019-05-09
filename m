From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [19.03] tensorflow-tensorboard requires tensorflow python module to be importable
Date: Thu, 09 May 2019 04:58:44 +0000
Message-ID: <61173.c490743768@nixpkgs.nixlore.dev>
In-Reply-To: <61173@nixpkgs.nixlore.dev>
References: <61173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61173#issuecomment-490743768
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally if I try to override the tensorflow-tensorboard derivation, I end up with really different results:

```nix
{
  pkgs ? import (fetchTarball https://github.com/NixOS/nixpkgs-channels/archive/cf3e277dd0bd710af0df667e9364f4bd80c72713.tar.gz) {},
  pythonPath ? "python36"
}:
  with pkgs;
  let
    python = lib.getAttrFromPath (lib.splitString "." pythonPath) pkgs;
  in
    {
      old = python.pkgs.tensorflow-tensorboard;
      new = python.pkgs.tensorflow-tensorboard.overridePythonAttrs (attrs: {
        propagatedBuildInputs = [
          python.pkgs.tensorflowWithoutCuda
        ] ++ attrs.propagatedBuildInputs;
      });
    }
```

Building the `old` produces:

```
/nix/store/4hpsjw1a9yvw2skx5kjjc0kp3lqy57ad-python3.6-tensorflow-tensorboard-1.13.0
├── bin
├── lib
└── nix-support

3 directories, 0 files
```

Building the `new` produces:

```
/nix/store/r8gg7wf3li6kh3nblvd2bvjnb3lgfhbr-python3.6-tensorflow-tensorboard-1.13.0
├── lib
└── nix-support

2 directories, 0 files
```

How can overriding the `propagatedBuildInputs` end up changing whether the `bin` directory exists or not?

Using `nix-diff` on both derivations only shows this:

```
> nix-diff /nix/store/5gyq5v9h6pqms0f79kjazqrnawlkif6k-python3.6-tensorflow-tensorboard-1.13.0.drv /nix/store/11nnqlpw3sns85rrsrillnib81484gqj-python3.6-tensorflow-tensorboard-1.13.0.drv

- /nix/store/5gyq5v9h6pqms0f79kjazqrnawlkif6k-python3.6-tensorflow-tensorboard-1.13.0.drv:{out}
+ /nix/store/11nnqlpw3sns85rrsrillnib81484gqj-python3.6-tensorflow-tensorboard-1.13.0.drv:{out}
• The set of input names do not match:
    + python3.6-tensorflow-1.13.1
• The environments do not match:
    propagatedBuildInputs=''
        /nix/store/ylx6i7ing1p53bnnciq6s0fyrhlh19c0-python3.6-tensorflow-1.13.1 /nix/store/1vjr8ywyvczgvf7wzzi149j1nzz6zh2l-python3.6-numpy-1.16.1 /nix/store/5rm6v6dfx6r62jzkl8sc7x70fs4pfhi9-python3.6-Werkzeug-0.14.1 /nix/store/2xj01vi4kbimkzaxf5s86y15wy0fzfh3-python3.6-protobuf-3.6.1 /nix/store/wsq8l0wq8vgmgjbdpd47i4zzl4rc8wcx-python3.6-Markdown-2.6.10 /nix/store/fzl93dl6576b7xhbdxqfz46q77xv1crr-python3.6-grpcio-1.18.0 /nix/store/arlf0ydxbkkd7cs4gzjkdi6yfgsip5g3-python3.6-absl-py-0.7.0 /nix/store/lwwk80ls3sb1dfljfsrrx6wlkjkd8imn-python3-3.6.8 /nix/store/kgiwzwf4q9107lv8cvpdqn79rmv5k54j-python3.6-setuptools-40.8.0
```
