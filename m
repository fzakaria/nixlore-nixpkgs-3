From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnURL is being build with the wrong configure switches
Date: Sun, 08 Oct 2017 18:58:49 +0000
Message-ID: <30219.c335029791@nixpkgs.nixlore.dev>
In-Reply-To: <30219@nixpkgs.nixlore.dev>
References: <30219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30219#issuecomment-335029791
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm I added `libgnurl` just to support gnunet (c372dc74c2bd583d7b05996cb5a9fc8fc8af19bf).

@ng-0, is it reasonable to expect nothing other than gnunet should ever depend on it? If so, I suggest we remove it from `all-packages.nix`, make it a local variable visible only to the gnunet expression, and make the changes you suggested in your original post.

Or can curl be used as a drop-in replacement? If so I suggest we just delete the `libgnurl` expression. Avoiding the kitchen sink is nice, but probably not worth the extra complexity in this case for the nix project.
