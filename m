From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox is slower than firefox-bin
Date: Mon, 05 Oct 2020 20:57:05 +0000
Message-ID: <76484.c703884398@nixpkgs.nixlore.dev>
In-Reply-To: <76484@nixpkgs.nixlore.dev>
References: <76484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76484#issuecomment-703884398
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a draft of LTO support (and some other stuff) into my firefox's [`common.nix`](https://github.com/S-NA/nixpkgs/blob/wip/firefox/pkgs/applications/networking/browsers/firefox/common.nix) for awhile now (since Firefox 79). The main change is Firefox is now built using `clang` and `lld` which allows easy LTO support. Going from Firefox 79 to 80 (and possibly 81 if it builds) required no significant changes which seems good.

I find it cleaner than what I originally had cobbled together to get LTO in https://github.com/NixOS/nixpkgs/issues/76484#issuecomment-673231152. I recently [hopefully] modified it to support Firefox 81. (It currently is building.) If someone is interested in testing it, make sure to override `ltoSupport = true;`. The main reason I have not tried to upstream it is the non-LTO Firefox configuration needs to be tested. In the event LTO breaks rather than delay an update, falling back to non-LTO should be easy. However, I am starting to wonder if that is really needed. Nevertheless, it needs more testing which is hard do because of long build times (which is purely from my own hardware limitations).
