From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Sun, 29 Nov 2026 19:34:33 +0000
Message-ID: <513841.c7261388370@nixpkgs.nixlore.dev>
In-Reply-To: <513841@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#issuecomment-7261388370
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129193433.eUFUHyDwkRy660D09yuPadhelNu4VS3Ah_Konr0JsYk@z>

I force-pushed a small fix.

Since #537108, `rustPlatform.cargoSetupHook` forces Rust builds to use system libraries instead of their vendored copies, including oniguruma. So `tokenizers-c` now needs `pkg-config` as nativeBuildInputs and `oniguruma` in its buildInputs. I squashed the fix into the `tokenizers-cpp` commit and rebased onto master.
