From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nativeBuildInputs gives non native dependencies when used with overrides in all-packages.nix
Date: Tue, 26 Mar 2019 04:43:13 +0000
Message-ID: <49526.c476473430@nixpkgs.nixlore.dev>
In-Reply-To: <49526@nixpkgs.nixlore.dev>
References: <49526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49526#issuecomment-476473430
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made https://github.com/NixOS/nixpkgs/pull/58327. The risk is doubly-spliced packages where we `include` an alias or something (instead of just `include`ing for `.override`) and then will end up with a doubly-spliced package with all the invariants broken.
