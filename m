From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord can't open links in Firefox
Date: Sat, 01 Feb 2020 01:02:45 +0000
Message-ID: <78961.c580972256@nixpkgs.nixlore.dev>
In-Reply-To: <78961@nixpkgs.nixlore.dev>
References: <78961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78961#issuecomment-580972256
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, Firefox usually requires latest NSS on every update so we cannot really fix that.

The issue is that [`LD_LIBRARY_PATH`](https://github.com/NixOS/nixpkgs/blob/769928e2138ce314e52423a6b6a72848d303281e/pkgs/applications/networking/instant-messengers/discord/base.nix#L36) gets inherited by child processes like firefox. I do not see other solution than adding the libraries to every ELF executable using `patchelf --add-needed` after stripping.
