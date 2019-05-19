From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustCrate should support nix-shell features
Date: Sun, 19 May 2019 01:28:04 +0000
Message-ID: <37945.c493719190@nixpkgs.nixlore.dev>
In-Reply-To: <37945@nixpkgs.nixlore.dev>
References: <37945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37945#issuecomment-493719190
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cargo unifies config by walking up the file tree looking for `.cargo/config` and ends with `$CARGO_HOME/config` (where `$CARGO_HOME` defaults to `$HOME/.cargo`). The shell environment could specify `CARGO_HOME` as pointing at a temporary directory that specifies the desired config. The only practical difference here is that a local `.cargo/config` in a parent directory could potentially override the values specified in the Nix-provided config (though not one in the current directory, as if the current directory already specifies the keys that Nix is adding, then the Nix build would fail as well due to duplicate keys as it appends its configuration onto any existing `.cargo/config` file).
