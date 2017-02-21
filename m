From: "jcbrand" <jcbrand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xserver inside a systemd container (Cannot open virtual console 7 (No such file or directory))
Date: Tue, 21 Feb 2017 13:53:19 +0000
Message-ID: <23043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23043
X-GitHub-Login: jcbrand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I upgraded from 16.03 to 16.09. I have a NixOS (systemd) container which runs xserver and I forwardX11 over ssh into that container so that I can run selenium webdriver tests. After the update, xserver no longer starts in my container. I get the error:

`xf86OpenConsole: Cannot open virtual console 7 (No such file or directory)`

Here's the full output from `journalctl` https://gist.github.com/jcbrand/c25cc4cc1e6e62de1695fce96216a0fd

### Steps to reproduce

Add the following to a container's .nix config file:

` xserver.enable = true;`

Here's my full container config: https://gist.github.com/jcbrand/be8335bb43af4c7337046f871dc3a77a

## Technical details

* System: 16.09.1764.ec7a66c (Flounder)
* Nix version:  nix-env (Nix) 1.11.6
* Nixpkgs version: 16.09.1764.ec7a66c"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23043
