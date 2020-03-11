From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hnix doesn't build on nixos-unstable
Date: Wed, 11 Mar 2020 12:00:29 +0000
Message-ID: <82233.c597592140@nixpkgs.nixlore.dev>
In-Reply-To: <82233@nixpkgs.nixlore.dev>
References: <82233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82233#issuecomment-597592140
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pmiddend From the error message, it appears that `regex-tdfa-text` depends on an older version of `regex-base`.

There are a couple possible ways to fix this.  Some of these may not work depending on the package:

1. Jailbreak `regex-tdfa-text` so it uses a later version of `regex-base`.
1. Get upstream to release a newer version of `regex-tdfa-text` so that it is compatible with the version of `regex-base` in nixpkgs.
