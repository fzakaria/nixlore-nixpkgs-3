From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/logstash: update and simplify to be fully compatible with new version
Date: Sat, 12 Oct 2013 10:32:37 +0000
Message-ID: <1066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1066
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New logstash config is not fully compatible with the way how this module used to generate config. New logstash config now supports conditional statements that can't be expressed with simple nix syntax, and even if we find a way to express it with nix syntax nobody is going to support this, based on how much logstash config syntax changes.

I simplified logstash config, by giving user an option to provide input, output and filter config as strings, nothing more fancy, but it works. I appriciate the original author who made an effort to convert nix syntax to logstash syntax, but this just does not work anymore.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1066
base-commit: 9ef07d859b23840e1a5d7d7125a6982720afa391
