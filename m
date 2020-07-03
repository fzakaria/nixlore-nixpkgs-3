From: "neirenoir" <neirenoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gimp: No module named gtk / plugins do not work
Date: Fri, 03 Jul 2020 02:19:47 +0000
Message-ID: <87883.c653299298@nixpkgs.nixlore.dev>
In-Reply-To: <87883@nixpkgs.nixlore.dev>
References: <87883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87883#issuecomment-653299298
X-GitHub-Login: neirenoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm this still doesn't work. Of note is that installing `(python.withPackages (pkg: with pkg; [ pygtk ])` will allow `import gtk` when used from the `python2` REPL, but GIMP will still not recognize it.

Tagging @jtojnar since they are tagged as the maintainer.
