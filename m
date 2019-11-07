From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Relax code style checks in python testing driver's testScripts's
Date: Thu, 07 Nov 2019 03:12:22 +0000
Message-ID: <72964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72964
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Currently the python testing driver runs this check on each test script
https://github.com/NixOS/nixpkgs/blob/85f3d86bea70fe0d76a7e3520966c58604f8e5e9/nixos/lib/testing-python.nix#L38

And this is great because it ensures a good code style within the testing scripts.
But unfortunately it isn't as straightforward as this, I can think of couple cases already where this can cause headaches for people
* generated testing scripts/injected

I wrote 
* https://github.com/NixOS/nixpkgs/blob/85f3d86bea70fe0d76a7e3520966c58604f8e5e9/nixos/tests/installed-tests/default.nix#L25

recently and it can error out on the final testing script, but that is already abstracted by this function so it doesn't really matter. I had to make special measure to try to appease black.

* nix store paths/nix values

We used nix to keep line width manageable in this test
* https://github.com/NixOS/nixpkgs/blob/85f3d86bea70fe0d76a7e3520966c58604f8e5e9/nixos/tests/gnome3.nix#L28

but if I were to port this to python I'd need to format the code like
```
machine.wait_until_succeeds(
    "su - alice -c '${startingUp} | grep -q true,..false'"
)
```

because those values get interpolated and then became really long.
Same if you use a nix store path attribute anywhere, it'll likely error out on the line being too long.

**Solutions**
We need to relax a lot of black's settings.
@adisbladis pasted these, as to what they're using personally:
* http://dpaste.com/1MPTRKR
* http://dpaste.com/2TW6V8N

And for sure relax string literal lengths to be larger, because of the reasons I mentioned.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72964
