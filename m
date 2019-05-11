From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Sat, 11 May 2019 08:14:35 +0000
Message-ID: <60788.c491490664@nixpkgs.nixlore.dev>
In-Reply-To: <60788@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#issuecomment-491490664
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still don't understand why using a standard directory is such a problem. `/var/lib` is not a magic string, it's the standard directory used by the `StateDirectory` option. You should expect to see all application states in this directory.

I really don't want to debate the meaning of the word _standard_ here, especially on the Nix issue tracker, as it is beside the point.
The point is, I do not want to have to guess where non-volatile data is located on the systems I maintain, reasons are stated above.
One of the main benefit of NixOS, at least for me, is that I do not have to drag magic constants around in my configuration (port numbers, directories, user ids, etc.). Instead, I can reference them in my derivations an be done with the whole problem, changes just converge.
If I now have to have a separate lookup table of paths that may or may not be used anymore without me noticing when the nix expressions changes, this feature becomes quite useless because now I have to _know_ these things again.
