From: "jakob1379" <jakob1379@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/t3code: init
Date: Mon, 09 Nov 2026 11:16:29 +0000
Message-ID: <566470.c6738694192@nixpkgs.nixlore.dev>
In-Reply-To: <566470@nixpkgs.nixlore.dev>
References: <566470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566470#issuecomment-6738694192
X-GitHub-Login: jakob1379
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109111629.eoTSL1M576ifMabKMvbzSDXxwGBRJxo2PdUfKwZZBE0@z>

Switched the default package back from `t3code-cli` to `t3code`, so this no longer depends on #555814. That PR hasn't moved, and I'd rather not hold the module on it. `t3code` on master already ships `bin/t3`, so the module works unchanged. The tradeoff is that the default closure includes Electron until the split lands. After that, the default can move to `t3code-cli` in a one-line follow-up.

The VM test passes on x86_64-linux at 48c4d4cdc3cf, and so does the scope check: the server logs "Agent scopes are on", and `codex app-server` runs in its own `t3code-codex-*.scope`. nixfmt is clean.

@qweered this is the default you asked for ("There is no t3code-cli here"). Could you re-review when you have a moment?
