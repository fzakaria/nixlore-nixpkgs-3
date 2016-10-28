From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zcash: init at 1.0.0
Date: Fri, 28 Oct 2016 16:47:25 +0000
Message-ID: <19944.c256970317@nixpkgs.nixlore.dev>
In-Reply-To: <19944@nixpkgs.nixlore.dev>
References: <19944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19944#issuecomment-256970317
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to ensure nested callPackage calls had the same versions of those
libs. I was having linking conflicts when linking libsnark without this. I
can try again perhaps I was mistaken.

On Oct 28, 2016 05:09, "Daniel Peebles" notifications@github.com wrote:

> ## _@copumpkin_ commented on this pull request.
> 
> In pkgs/top-level/all-packages.nix
> https://github.com/NixOS/nixpkgs/pull/19944#pullrequestreview-6230577:
> 
> > @@ -12068,8 +12070,17 @@ in
> 
>    altcoins = recurseIntoAttrs ( callPackage ../applications/altcoins {
>      callPackage = newScope { boost = boost155; };
> -  } );
> -  } ) // (
> -    let callPackage = newScope { boost = boost162; openssl = openssl_1_1_0; };
> 
> If it really wants particular versions of boost and openssl, wouldn't it
> be easier to just use those parameter names in the expression?
> 
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/19944#pullrequestreview-6230577,
> or mute the thread
> https://github.com/notifications/unsubscribe-auth/AACyHjiXy9GG-SO9o1BRp3EpFjioCs_0ks5q4eX1gaJpZM4KjJZp
> .
