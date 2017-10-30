From: "yuriaisaka" <yuriaisaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skk-dicts: init at 2017-10-26
Date: Mon, 30 Oct 2017 19:45:56 +0000
Message-ID: <30960.c340562188@nixpkgs.nixlore.dev>
In-Reply-To: <30960@nixpkgs.nixlore.dev>
References: <30960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30960#issuecomment-340562188
X-GitHub-Login: yuriaisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropped darwin support because `iconv` the utility (not library) isn't available in the standard package build environment, and most implementations of SKK Japanese input method on macOS appear to distribute SKK dictionaries on their own.

 (Presumably `iconv` the utility is in `${libiconv}/bin` on darwin, whereas it's in ${glibc.bin}/bin` on linux.)
