From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: Steam openssl fix
Date: Tue, 21 Feb 2017 22:29:48 +0000
Message-ID: <23034.c281503230@nixpkgs.nixlore.dev>
In-Reply-To: <23034@nixpkgs.nixlore.dev>
References: <23034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23034#issuecomment-281503230
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood It won't even supress the warning, actually it will double their number :D The only possible advantage would be to override OpenSSL everywhere so if Steam has a 64-bit part with static OpenSSL it would also be fixed.

About alternative: yes, I wanted to prosose this too but I tried to use it already some time ago when we needed to preload PulseAudio and it turns out `$LIB` is `lib` on both 64- and 32-bit versions of `ld.so` on NixOS. Maybe I just did something the wrong way though...

I'll test it and merge in several days, thanks.
