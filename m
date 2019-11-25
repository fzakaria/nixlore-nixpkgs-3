From: "zopsicle" <zopsicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make the Erlang and Java grades optional for Mercury
Date: Mon, 25 Nov 2019 12:47:55 +0000
Message-ID: <74142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74142
X-GitHub-Login: zopsicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mercury package has a [dependency on erlang and jdk][depproof] so that the Mercury compiler can generate code for the Erlang and Java targets. However these are huge dependencies adding up to 1.5 GB to be downloaded from the Nix cache, even if these features are not going to be used.

I’d like to make a change to the Nix expression that makes these dependencies optional, but I’m not sure how to incorporate that into Nixpkgs, any suggestions? Perhaps have four packages: mercury, mercury-erlang, mercury-jdk, mercury-erlang-jdk, all defined in terms of a single parameterized package that allows you to pass null for the erlang and jdk packages.

[depproof]: https://github.com/NixOS/nixpkgs/blob/4ad6f1404a8cd69a11f16edba09cc569e5012e42/pkgs/development/compilers/mercury/default.nix#L1-L2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74142
