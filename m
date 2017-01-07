From: "dan-passaro" <dan-passaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixops not installing because pyjwt tests fail
Date: Sat, 07 Jan 2017 06:08:25 +0000
Message-ID: <21730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21730
X-GitHub-Login: dan-passaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Running `nix-env -i nixops` fails to install nixops

### Steps to reproduce

    $ nix-env -i nixops
    [... failed build output, including pyjwt tests...]

For the curious, I've attached the [full output of the command](https://github.com/NixOS/nixpkgs/files/691296/build-output.txt). It looks like perhaps some internal API that pyjwt was relying on (RSA._RSAobj) is no longer available... but that's pure speculation on my part.

## Technical details

* System: Arch Linux rolling
* Nix version: nix-env (Nix) 1.11.5
* Nixpkgs version: 17.03pre98398.7215118

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21730
