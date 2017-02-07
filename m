From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Boogie is broken on darwin
Date: Tue, 07 Feb 2017 14:43:03 +0000
Message-ID: <22519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22519
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The status of Hydra job ‘nixpkgs:trunk:dotnetPackages.Boogie.x86_64-darwin’ is "Failed".  For details, see https://hydra.nixos.org/build/47914149.

The following dependent job also failed: nixpkgs:trunk:dafny.x86_64-darwin (https://hydra.nixos.org/build/47912762)

Apparently the builder (mono?) cannot find libgdiplus when it needs it. I have no way to debug this on darwin, so any help would be useful. The straightforward solution is to disable boogie on darwin.

/cc @taktoa, any idea ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22519
