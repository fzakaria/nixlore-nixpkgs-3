From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bro: 2.5.5 -> 2.6.2
Date: Wed, 05 Jun 2019 16:48:52 +0000
Message-ID: <62695.c499165153@nixpkgs.nixlore.dev>
In-Reply-To: <62695@nixpkgs.nixlore.dev>
References: <62695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62695#issuecomment-499165153
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initial Feedback:
A big change that comes with 2.6 is the introduction of the `broker` communications layer and library, this has some implications:
- Add `caf` to buildInputs and `"-DCAF_ROOT_DIR=${caf}"` to cmakeFlags, otherwise the internal version will be used adding unnecessary compilation time.
- Add `rocksdb` to buildInputs to enable brokers store module.
- The broker python bindings require the `ipaddress` module which was introduced in python-3.3, so the python parameter should be switched to python3.
- It would be nice to have a `toPythonModule` entry in `pythonPackages.nix`, otherwise the module will be hidden from users.
- The `geoip` dependency can be replaced with `libmaxminddb`, this also enables a requirement for `ncurses` in one of the tests.
