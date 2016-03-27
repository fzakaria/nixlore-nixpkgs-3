From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Workaround Skype segfault
Date: Sun, 27 Mar 2016 12:44:23 +0000
Message-ID: <14245.c202056554@nixpkgs.nixlore.dev>
In-Reply-To: <14245@nixpkgs.nixlore.dev>
References: <14245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14245#issuecomment-202056554
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I haven't disabled it -- the idea was to make Hydra build `qt4-clang` for i686 (for Skype), but not for x86_64. My solution was to add `qt4-clang` to `all-packages` (so Hydra would see it), but force it to build only on `i686-linux` in `release.nix`. I'm not sure I've done it the right way, though.
