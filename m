From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openssh: Consider using Apple's source release on darwin
Date: Sat, 01 Jun 2019 06:07:51 +0000
Message-ID: <62353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62353
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Apple ships a patched version of ssh on its system to add a `UseKeychain` config directive. Apple also makes the patched source available at [opensource.apple.com](https://opensource.apple.com), and the version for [macOS 10.14.1](https://opensource.apple.com/release/macos-10141.html) is available as [OpenSSH-220.220.4](https://opensource.apple.com/tarballs/OpenSSH/OpenSSH-220.220.4.tar.gz) (I don't know what the version numbering here means).

It would be great if Nix could use this patched version when compiling for Darwin, so that way my existing `~/.ssh/config` will continue to work and e.g. I can use Mosh or anything else that happens to depend on `openssh`.

CC @eelco @aneeshusa

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62353
