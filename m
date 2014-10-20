From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-mod shouldn't pull in emacs by default
Date: Mon, 20 Oct 2014 09:33:41 +0000
Message-ID: <4561.c59715073@nixpkgs.nixlore.dev>
In-Reply-To: <4561@nixpkgs.nixlore.dev>
References: <4561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4561#issuecomment-59715073
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During build it gets used to compile the emacs lisp files, but it shouldn't stick around as a runtime dependency indeed. It seems it ends up in `package.conf.d`'s `library-dirs`. It should be possible to take it out in `postInstall`.
