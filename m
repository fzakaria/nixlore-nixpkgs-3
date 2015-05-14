From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make-bootstrap-tools-cross.nix build failure
Date: Thu, 14 May 2015 09:03:41 +0000
Message-ID: <7834.c101978550@nixpkgs.nixlore.dev>
In-Reply-To: <7834@nixpkgs.nixlore.dev>
References: <7834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7834#issuecomment-101978550
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, open_locale_archive comes from a nixpkgs patch to glibc: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/glibc/nix-locale-archive.patch

Testing now by changing its declaration from `static int open_locale_archive()` to `static int open_locale_archive(void)` (ref http://stackoverflow.com/questions/42125/function-declaration-isnt-a-prototype).
