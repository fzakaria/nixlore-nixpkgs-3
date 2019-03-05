From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] filezilla: 3.31.0 -> 3.40.0, libfilezilla: 0.13.0 -> 0.15.1
Date: Tue, 05 Mar 2019 16:49:00 +0000
Message-ID: <56883.c469757462@nixpkgs.nixlore.dev>
In-Reply-To: <56883@nixpkgs.nixlore.dev>
References: <56883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56883#issuecomment-469757462
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, my commits are mostly cleaning things up:

* Switched back to `fetchurl`
* For these source files there is no need for autoreconf
* Move some dependencies to `nativeBuildInputs` or remove them totally
* Add configure flag `--disable-autoupdatecheck` to FileZilla
* Set `enableParallelBuilding` to true
* Get `gtk` through `wxGTK30`

Unfortunately it has still assertion failures and it segfaults whenever Session Manager pops up.

A quick FileZilla code finds `wxStaticCast` in `src/dbus/wxdbusconnection.h`, not sure if it is related to the segfault.
