From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: common-updater-scripts: incorrect handling of latest nix's hash mismatch messages
Date: Tue, 05 Feb 2019 21:38:44 +0000
Message-ID: <54962.c460814013@nixpkgs.nixlore.dev>
In-Reply-To: <54962@nixpkgs.nixlore.dev>
References: <54962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54962#issuecomment-460814013
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix-hash --flat --base32 --type sha256 $(nix-instantiate -A "$attr.src" --json --eval --strict)`

Can we do that on a path that isn't valid? I was going to try `nix hash-path` or so but basically they all have the same problem :).  Maybe we should just add the extra sed :innocent:.
