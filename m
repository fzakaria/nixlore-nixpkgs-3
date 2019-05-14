From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chit: init at 0.1.12
Date: Tue, 14 May 2019 00:35:35 +0000
Message-ID: <61428.c492034798@nixpkgs.nixlore.dev>
In-Reply-To: <61428@nixpkgs.nixlore.dev>
References: <61428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61428#issuecomment-492034798
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so the result of the darwin build had a weird thing happen but it's probably a transient error
```
trying https://github.com/peterheesterman/chit/archive/0.1.12.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   128    0   128    0     0    415      0 --:--:-- --:--:-- --:--:--   415
100  166k    0  166k    0     0   122k      0 --:--:--  0:00:01 --:--:--  352k
unpacking source archive /private/tmp/nix-build-source.drv-0/0.1.12.tar.gz
building '/nix/store/7amla5f4hwd2f03ankwprqcrrxwj26dg-chit-0.1.12-vendor.drv'...
unpacking sources
unpacking source archive /nix/store/g3qhzd314lmqh6jyykmpgidm98k2gh80-source
source root is source
patching sources
installing
    Updating crates.io index
error: failed to sync
Caused by:
  failed to load pkg lockfile
Caused by:
  failed to fetch `https://github.com/rust-lang/crates.io-index`
Caused by:
  unexpected return value from ssl handshake -9808; class=Ssl (16)
Traceback (most recent call last):
  File "/nix/store/k05wxmyimfvrfn3j86ghliqjsgkrznrl-cargo-vendor-normalise/bin/.cargo-vendor-normalise-wrapped", line 42, in <module>
    main()
  File "/nix/store/k05wxmyimfvrfn3j86ghliqjsgkrznrl-cargo-vendor-normalise/bin/.cargo-vendor-normalise-wrapped", line 17, in main
    assert list(data.keys()) == ["source"]
AssertionError
```
And it built the second time.
