From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nix copy --to ssh` is slow on high-latency links
Date: Fri, 16 Nov 2018 18:06:15 +0000
Message-ID: <50466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50466
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
For links with a high bandwidth-delay product, e.g. when copying a Nix closure to a datacenter on the other side of the planet, the copy progresses far slower than expected.

Observed behaviour is that individual files are copied at the link speed, but each new file requires at least one roundtrip.

The copies should ideally be pipelined.

### Steps to reproduce

`nix copy /run/current-system --to ssh://<Anywhere with high latency and high bandwidth>`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.81, NixOS, 18.09pre-git (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.1.3`
 - nixpkgs: `/etc/nix-system-pkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50466
