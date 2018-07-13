From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Fri, 13 Jul 2018 17:30:22 +0000
Message-ID: <41340.c404900627@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-404900627
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nh2 I've re-opened the issue, https://gcc.gnu.org/bugzilla/show_bug.cgi?id=86030 it seems however that in part it's a configuration thing. when GCC is build with --with-gnu-ld will treat the response files correctly. (this behaviour seems to be undocumented.).
> 
> So it seems that only the environment variables stuff may still be an issue. But who knows.. maybe there's another undocumented flag..

@Mistuke Uh OK, interesting. Is the `--with-gnu-ld` something that we can use in general or does that put some restrictions on us? If we can use it, then we probably need only the env var upstream fix indeed.
