From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromium.nix test failure
Date: Sun, 22 Nov 2015 19:46:56 +0000
Message-ID: <11208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11208
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Newbie user bug report:

I am experimenting with the NixOS test suite and I found that one of the standard tests is failing:
```
$ nix-build '<nixpkgs/nixos/tests/chromium.nix>' 
...
trying http://tesseract-ocr.googlecode.com/files/tesseract-ocr-3.02.eng.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0        0 --:--:-- --:--:-- -  0    0     0-:--:--     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (22) The requested URL returned error: 404 Not Found
error: cannot download nixos.svg from any mirror
builder for ‘/nix/store/jgis2if9p0p8cb4mhvlpdpi6b6d45hjw-nixos.svg.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/0026wmbiakn5n6rrmm0h5qj60finia8z-chromium-startup.html.drv’: 1 dependencies couldn't be built
...
```
Questions:
1. How can I see whether this test is running/passing/failing on the upstream Hydra?
2. How do I find the root cause?
3. How do I fix it?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11208
