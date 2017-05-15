From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gcc wrapper does not wrap gcc-ranlib, gcc-ar
Date: Mon, 15 May 2017 08:13:02 +0000
Message-ID: <25795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25795
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

To compile static libraries with LTO (I'm not sure of the exact details of which switches break this without), it's necessary to use gcc-ranlib and gcc-ar instead of plain ranlib/ar. These are not exposed by the gcc wrapper, however.

### Steps to reproduce

`nix-shell -p gcc --run gcc-ranlib`

## Technical details

- System: 17.03.1123.4a7a03913d (Gorilla)
- Nix version: nix-env (Nix) 1.11.8
- Nixpkgs version: "17.03.1123.4a7a03913d"
- Sandboxing enabled: yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25795
