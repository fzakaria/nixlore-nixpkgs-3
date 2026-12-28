From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sing-box: 1.14.8 -> 1.14.12
Date: Mon, 28 Dec 2026 18:28:16 +0000
Message-ID: <608505.c8160150044@nixpkgs.nixlore.dev>
In-Reply-To: <608505@nixpkgs.nixlore.dev>
References: <608505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608505#issuecomment-8160150044
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test failure seems unrelated, probably due to gixy update (https://github.com/NixOS/nixpkgs/commit/dc84c8b70f43)
I removed nginx allow/deny rules, since they didn't do anything
nginx executes directives by phases, and return in the `rewrite` phase answers 200 to all clients before access phase is reached
