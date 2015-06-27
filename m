From: "gitfoxi" <gitfoxi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using Nix to install Nix does the wrong thing in a prefix environment
Date: Sat, 27 Jun 2015 22:45:22 +0000
Message-ID: <8533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8533
X-GitHub-Login: gitfoxi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To build a prefix environment you have to go build `nix` with `--prefix` and some other configurations described in the manual. After the environment is up, you might think, why not start by using Nix to build Nix? It does the wrong thing. Rather than inheriting the configuration it builds a Nix that thinks there's a `/nix`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8533
