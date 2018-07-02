From: "Mistuke" <Mistuke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Mon, 02 Jul 2018 12:51:40 +0000
Message-ID: <41340.c401794052@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-401794052
X-GitHub-Login: Mistuke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 I've re-opened the issue, https://gcc.gnu.org/bugzilla/show_bug.cgi?id=86030 it seems however that in part it's a configuration thing. when GCC is build with `--with-gnu-ld` will treat the response files correctly. (this behaviour seems to be undocumented.).

So it seems that only the environment variables stuff may still be an issue.  But who knows.. maybe there's another undocumented flag..
