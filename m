From: "gleachkr" <gleachkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: angr
Date: Thu, 05 Dec 2024 18:14:13 +0000
Message-ID: <67413.c2521095989@nixpkgs.nixlore.dev>
In-Reply-To: <67413@nixpkgs.nixlore.dev>
References: <67413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67413#issuecomment-2521095989
X-GitHub-Login: gleachkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the `versionAtLeast` in the `broken` attribute quite right? `versionAtLeast` is true on an [exact match](https://github.com/NixOS/nixpkgs/blob/5873ae414338dbc4aa264cf3d53c4180dc5b592d/lib/strings.nix#L1642), but I think the version in the string there is the one that angr is [pinning unicorn](https://github.com/angr/angr/blob/30ade5de905ac9e4e68dfdfb5b88ad11aa47c99c/pyproject.toml#L2) at, so an exact match is what would make this non-broken.
