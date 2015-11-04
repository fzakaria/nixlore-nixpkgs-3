From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages without X dependencies
Date: Wed, 04 Nov 2015 08:15:54 +0000
Message-ID: <10811.c153630081@nixpkgs.nixlore.dev>
In-Reply-To: <10811@nixpkgs.nixlore.dev>
References: <10811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10811#issuecomment-153630081
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that the overrides don't make it down to the emacs package level. You might still get emacs without X but the build depends on X libraries, because the emacs packages pull those via un-overrided emacs dependency. This is unfortunate for those who want emacs without X on a server or on systems, where X doesn't build or takes too long (e.g. on ARM).
