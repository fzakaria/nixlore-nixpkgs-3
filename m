From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] firefox: 70.0.1 -> 71.0
Date: Tue, 03 Dec 2019 17:56:18 +0000
Message-ID: <74905.c561283501@nixpkgs.nixlore.dev>
In-Reply-To: <74905@nixpkgs.nixlore.dev>
References: <74905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74905#issuecomment-561283501
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you check if it builds with Rust 1.39? Currently we have a line `inherit (rustPackages_1_38_0) cargo rustc;` in `firefoxPackages` which would be nice to get rid of.

Firefox will probably work (at least 71.x) but the tor browser will not work just yet.

I am planning on reworking the way we are currently passing packages into this as it isn't very flexible enough for the variants of packages we are building with `firefoxPackages`.
