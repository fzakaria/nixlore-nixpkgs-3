From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bower2nix generates the wrong hash
Date: Mon, 20 Jul 2015 20:22:38 +0000
Message-ID: <8912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8912
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the following `bower.json`:
``` json
{
  "name": "test",
  "version": "0.0.0",
  "dependencies": {
    "tipsy": "*"
  }
}
```
```
$ nix-build -E "with import <nixpkgs> {}; pkgs.callPackage ($(bower2nix bower.json /dev/stdout)) {}"
these derivations will be built:
  /nix/store/f494jasghb1nhdcgr0yi4nwpdi10lxxi-tipsy-0.1.7.drv
  /nix/store/3m0i74dl3p64dmnyg06vs51h9h3c8dd9-bower-env.drv
building path(s) ‘/nix/store/4r5sjdv3vk0nlhv7iywf5frnb894v1vv-tipsy-0.1.7’
{"name":"tipsy","homepage":"https://github.com/jaz303/tipsy","version":"0.1.7","_release":"0.1.7","_resolution":{"type":"version","tag":"v0.1.7","commit":"57ec6ab3479e5af820fdacf61770a8f5f5c33878"},"_source":"git://github.com/jaz303/tipsy.git","_target":"0.1.7"}output path ‘/nix/store/4r5sjdv3vk0nlhv7iywf5frnb894v1vv-tipsy-0.1.7’ should have r:sha256 hash ‘01kvfmmq75s6dwpr0f1i0i41lpj2vf9sqf4c4xmm6kaw53jdxiij’, instead has ‘0ldkxrl2vklw40afji09kmq1qqw71w1df77fp0bsv8ndnhnrdhr8’
cannot build derivation ‘/nix/store/3m0i74dl3p64dmnyg06vs51h9h3c8dd9-bower-env.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/3m0i74dl3p64dmnyg06vs51h9h3c8dd9-bower-env.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8912
