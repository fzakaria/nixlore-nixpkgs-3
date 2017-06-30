From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3: add `configFile` to enable cutom configuration locations
Date: Fri, 30 Jun 2017 15:01:02 +0000
Message-ID: <26983.c312291362@nixpkgs.nixlore.dev>
In-Reply-To: <26983@nixpkgs.nixlore.dev>
References: <26983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26983#issuecomment-312291362
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bennofs I refactored my change (inspired by the `termite` derivation).
In the end the code uses the `i3` derivation itself or a `symlinkJoin` construct based on the `i3` derivation.
This avoids a complete rebuild of `i3` in case of a config location change. On the other hand it keeps both components in one expression to avoid that the `windowManagers` module needs extra-logic to distinguish from `i3` and some `i3-config` package
