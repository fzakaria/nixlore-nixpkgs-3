From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.txtorcon: 18.0.2 -> 18.3.0
Date: Sun, 21 Oct 2018 16:11:21 +0000
Message-ID: <47670.c431681563@nixpkgs.nixlore.dev>
In-Reply-To: <47670@nixpkgs.nixlore.dev>
References: <47670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47670#issuecomment-431681563
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jluttine I'm getting a failure with nox-review here :

```shell
builder for '/nix/store/ah41qvfvkivwivj3ynq280bmqsv8f40m-python2.7-autobahn-18.8.2.drv' failed with exit code 1
cannot build derivation '/nix/store/xb22ljacjmm4w2ny8a5zb9vrs3n9lwrd-python2.7-magic-wormhole-0.10.5.drv': 1 dependencies couldn't be built
error: build of '/nix/store/68ifppjl9jxxhbk1q08rnd1rz426v63z-python3.6-txtorcon-18.3.0.drv', '/nix/store/7bq1lwv4malw0nqa96ldv29zpbv5grk0-python3.6-magic-wormhole-0.10.5.drv', '/nix/store/qwjjhap4plbys0piicvni3png296f85x-python2.7-txtorcon-18.3.0.drv', '/nix/store/rspz6p9dn4iyyjj8173b4rf78znhcz32-Transporter-1.3.3.drv', '/nix/store/xb22ljacjmm4w2ny8a5zb9vrs3n9lwrd-python2.7-magic-wormhole-0.10.5.drv' failed
The invocation of "nix-build -A python27Packages.txtorcon -A python27Packages.magic-wormhole -A python36Packages.magic-wormhole -A transporter -A magic-wormhole -A python36Packages.txtorcon /home/xxx/.nox/nixpkgs" failed
```

Scrolling up a little I found :
```shell
Collecting txaio>=18.8.1 (from autobahn==18.8.2)
creating build/lib/txtorcon
copying txtorcon/web.py -> build/lib/txtorcon
  Could not find a version that satisfies the requirement txaio>=18.8.1 (from autobahn==18.8.2) (from versions: )
copying txtorcon/log.py -> build/lib/txtorcon
copying txtorcon/testutil.py -> build/lib/txtorcon
No matching distribution found for txaio>=18.8.1 (from autobahn==18.8.2)
```

I'm guessing `txaio` needs a version bump too?
