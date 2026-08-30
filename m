From: "archer-65" <archer-65@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongoc_2: init at 2.6.1
Date: Sun, 30 Aug 2026 15:34:39 +0000
Message-ID: <411219.c5469608161@nixpkgs.nixlore.dev>
In-Reply-To: <411219@nixpkgs.nixlore.dev>
References: <411219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411219#issuecomment-5469608161
X-GitHub-Login: archer-65
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260830153439.dR9YRUpSpy_PQ6Ez1n7FuM5YJ08R4SAo713U1OOD_1k@z>

@SuperSandro2000 @qweered So, I’m a little unsure which direction to take here. Sharing a generic.nix between the two separate by-name directories triggers NPV-123. [The documented multi-version approach](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#recommendation-for-new-packages-with-multiple-versions) is to colocate both versions and expose them through all-packages.nix, but that seems to conflict with the preference to move away from all-packages.nix.

What should we prefer then? The documented multi-version approach, or should I keep both packages in by-name and implement mongoc_2 overriding mongoc attrs?
