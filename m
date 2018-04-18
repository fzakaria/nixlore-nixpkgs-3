From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rustup can't find crate "std"
Date: Wed, 18 Apr 2018 09:09:13 +0000
Message-ID: <25863.c382319098@nixpkgs.nixlore.dev>
In-Reply-To: <25863@nixpkgs.nixlore.dev>
References: <25863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25863#issuecomment-382319098
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you should use the Mozilla nix overlay.
```
(latest.rustChannels.nightly.rust.override { extensions = [ "rust-src" ]; targets = [ "wasm-unknown-linux-unknown" ];})
```

That should give you a rust with all the things you need :) (I'm unsure if the target name is correct, but it print a list of available targets if something is not correct)
