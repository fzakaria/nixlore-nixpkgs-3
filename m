From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: Steam openssl fix
Date: Tue, 21 Feb 2017 02:05:14 +0000
Message-ID: <23034.c281224784@nixpkgs.nixlore.dev>
In-Reply-To: <23034@nixpkgs.nixlore.dev>
References: <23034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23034#issuecomment-281224784
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ValveSoftware/steam-for-linux/issues/4619

Describes the root problem: it's statically linked against openssl `--no-engine`, but the symbols are public, so dynamically loading openssl (e.g. via mesa) does bad things.
