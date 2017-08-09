From: "casey" <casey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mpDris2: add mutagen for cover art support
Date: Wed, 09 Aug 2017 08:13:58 +0000
Message-ID: <28063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28063
X-GitHub-Login: casey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building mpDris2 with mutagen allows it to extract cover art from songs.

I added mutagen as a build input; mpDris2 autodetects this and enables cover art support.

I tested it with:

`nix-shell --option build-use-sandbox true -I nixpkgs=. -p mpdris2`

And confirmed that cover art support was enabled.

The reason why some packages are in `propagatedBuildInputs` and some are in `pythonPath` is a bit mysterious to me, but I tested if it worked without putting mutagen in`pythonPath` and it was fine, so I left it out.

- [x] Tested using sandboxing
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [N/A] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [N/A] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28063
base-commit: 90282d95bd5c468a10bd06315023830a752918e2
