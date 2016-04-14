From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Glib-alike packages with lib/pkgname/include/pkgnameconfig.h are splitted the wrong way
Date: Thu, 14 Apr 2016 10:30:45 +0000
Message-ID: <14673.c209870265@nixpkgs.nixlore.dev>
In-Reply-To: <14673@nixpkgs.nixlore.dev>
References: <14673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14673#issuecomment-209870265
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, it was late in the night and I should have pointed out more ^^. The story goes like this:

1) I've noticed problem with finding these headers by CMake and opened this.
2) Thought it would be good to move them to `dev`, but feared that there might be many of packages like this.
3) Moved it for `glib` but encountered a problem later when some `glib` utility was not able to find this header.
4) Moved to just symlinking it to `dev` to have CMake find them automatically.
5) After some time, understood that (luckily -- that's what I meant in the last message) there are not many packages that we split and that move headers there.
6) After yet more time understood that my solution fixes nothing -- CMake still has to be pointed at these headers. So I've commited https://github.com/NixOS/nixpkgs/commit/755e4633c7e6778f9883f005930a5af471945151 and closed this.
