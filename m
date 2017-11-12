From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Package hexd and pixd
Date: Sun, 12 Nov 2017 21:45:00 +0000
Message-ID: <31567.c343770556@nixpkgs.nixlore.dev>
In-Reply-To: <31567@nixpkgs.nixlore.dev>
References: <31567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31567#issuecomment-343770556
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bit confusing, but it is intentional. https://github.com/NixOS/nixpkgs/commit/c3255fe8ec326d2c8fe9462d49ed83aa64d3e68f was made with the purpose to make all sources with the same content to be considered the same — in the case of `fetchFromGitHub` regardless of the owner, repo, and rev. Nix will not redownload your source and will not rebuild your derivation unless you change the hash. (Or it will rebuild your derivation from the old source if you change the derivation without changing source hash.) You may use `nix-prefetch-url '<nixpkgs>' -A hexd.src` to redownload and recompute it.
