From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Theano stopped working: attempts to use a wrapped linker at runtime
Date: Fri, 02 Nov 2018 15:22:57 +0000
Message-ID: <45463.c435415753@nixpkgs.nixlore.dev>
In-Reply-To: <45463@nixpkgs.nixlore.dev>
References: <45463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45463#issuecomment-435415753
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you really want to disable the check for pulling in things outside of your nix store, I believe changing
```
$(declare -xp | sed -e '/^[^=]\+="\('"''${NIX_STORE//\//\\/}"'\|[^\/]\)/!d')
```
to
```
$(declare -xp | sed -e '/^[^=]\+="\('"''${NIX_STORE//\//\\/}"'\|[^\/]\)/!d' -e '/NIX_ENFORCE_PURITY/d' )
```
in the `wrapped` command in the derivation should do the trick.  This will cause it not to check for linking in any paths outside of the store or your home directory.

Out of curiosity, what is the error you are seeing?  From the prior report it was that `/raid/data1/home/ilya/.theano` was being used, and, presumably, this differed from `$HOME/.theano`.  Is this no longer the case with 18.09?  Does the path it mentions match `$HOME/.theano`?

Thanks!  -Tyson
