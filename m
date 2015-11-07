From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Standardize all-packages.nix arguments and stdenv attributes
Date: Sat, 07 Nov 2015 21:36:00 +0000
Message-ID: <10874.c154753524@nixpkgs.nixlore.dev>
In-Reply-To: <10874@nixpkgs.nixlore.dev>
References: <10874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10874#issuecomment-154753524
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today, by coincidence, I tried cross-compiling things with mingw but
that failed because of libiconv, so it might not only be duplicated but
more importantly, it does not work.  libiconv error was caused by assert
!stdenv.isLinux or something like that, which should be an assertion on
the target and not on the host.  Thanks a lot for looking into this!
