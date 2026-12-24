From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] magpie: init at 0.1.7428
Date: Thu, 24 Dec 2026 12:53:23 +0000
Message-ID: <606900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606900
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224125323.PuTHSgYfIBYlFQdJIplDBqXioKDKjrzrZoEenrJCY3E@z>

Adds [magpie](https://github.com/yetone/magpie), a local gateway and model picker for AI agents.

The package builds the terminal-only binary from upstream source with `tags = [ "nogui" "grpcnotrace" ]` and `CGO_ENABLED = 0`. Upstream's tests need network access, so `doCheck = false` is documented.

This also removes the stale `magpie` alias that threw for the old budgie-desktop package; the name is now used by this package.

## Things done

- [x] Built on `x86_64-linux`.

AI assistance: the derivation was drafted with `pi`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/606900
base-commit: fd174b72b83995b48278c012946dc9cf85ff2211
