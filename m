From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nativeBuildInputs gives non native dependencies when used with overrides in all-packages.nix
Date: Mon, 14 Jun 2021 16:29:11 +0000
Message-ID: <49526.c860820911@nixpkgs.nixlore.dev>
In-Reply-To: <49526@nixpkgs.nixlore.dev>
References: <49526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49526#issuecomment-860820911
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar This is working as intended. `pkg-config` is prefixed for the cross case, i. e. it is `aarch64-unknown-linux-gnu-pkg-config` in this case. So a good reminder to always use `$PKG_CONFIG` instead of `pkg-config` :)
