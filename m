From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc with musl target
Date: Mon, 30 Nov 2020 03:09:04 +0000
Message-ID: <71195.c735519143@nixpkgs.nixlore.dev>
In-Reply-To: <71195@nixpkgs.nixlore.dev>
References: <71195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71195#issuecomment-735519143
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh! It works fine when I use rustc 1.45, because it the issue described above is https://github.com/NixOS/nixpkgs/issues/94228. So we already have a rustc compiler capable of building for musl in nixpkgs, and it is even in the binary cache. Maybe we should add a line to the static overlay to set the default rust version to 1.45 when building pkgsStatic.*.
