From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cc-wrapper: Hygiene and `set -u`
Date: Mon, 07 Aug 2017 14:59:21 +0000
Message-ID: <27672.c320687887@nixpkgs.nixlore.dev>
In-Reply-To: <27672@nixpkgs.nixlore.dev>
References: <27672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27672#issuecomment-320687887
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Found it. The problem is very silly; I slurped `NIX_DONT_SET_RPATH` twice so it gets defined as `1 1`.

(For cross I'll eventually need to have a different monoid for these numeric env vars, but for native it suffices to just stop slurping twice.)
