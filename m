From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protobuf3: support cross compilation
Date: Mon, 15 Oct 2018 08:26:34 +0000
Message-ID: <48450.r164593564@nixpkgs.nixlore.dev>
In-Reply-To: <48450@nixpkgs.nixlore.dev>
References: <48450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48450#pullrequestreview-164593564
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

In principle, LGTM. Not sure I like this `externalProtoc` though — it took reading almost the whole diff for me to realise it was a boolean and not a reference to some external protoc. While this could be fixed by just changing the name to e.g. `useExternalProtoc` (which indicates the booleanness better) I think a better approach might be to just use `(stdenv.hostPlatform != stdenv.buildPlatform)` in generic-v3.nix (maybe with a let binding if you need to use it in multiple locations) directly. This results in much less cruft in `all-packages.nix` (in fact allowing it to remain completely as is) and avoids the need to thread the variables through in `protobuf/3.*.nix`.
