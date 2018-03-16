From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: Hollow Knight freezes
Date: Fri, 16 Mar 2018 00:04:03 +0000
Message-ID: <35453.c373561074@nixpkgs.nixlore.dev>
In-Reply-To: <35453@nixpkgs.nixlore.dev>
References: <35453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35453#issuecomment-373561074
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've investigated this a bit; seems native-only Steam is broken now due to segfault inside our `libdbus` called by vendor-provided `libSDL-2.0.so` (which we cannot easily override). Your initial issue however is because of some problem with stock Steam Runtime. Given that most libraries there are unchanged it may be possible there's a bug in the game or it explicitly expects no Steam Runtime. Are there reports of successful Hollow Knight runs on Linux?
