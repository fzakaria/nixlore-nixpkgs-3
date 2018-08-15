From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shells: Avoid overriding the environment for other child shells
Date: Wed, 15 Aug 2018 07:35:17 +0000
Message-ID: <44720.c413118233@nixpkgs.nixlore.dev>
In-Reply-To: <44720@nixpkgs.nixlore.dev>
References: <44720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44720#issuecomment-413118233
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't like how complicated this gets, especially in the `bash` case. AFAICS all the cited issues are about simple env reset. Why do you treat login shells differently then?

Yeah, the bash code gets pretty ugly. The reasoning came from @rycee's [comment](https://github.com/NixOS/nixpkgs/issues/33219#issuecomment-388500374). When thinking it through I agree that preserving the semantics probably isn't worth the complications. And I'm not even sure if login shells clearing some of the environment is a common semantic?

If we're only sourcing the basic environment once then a common guard in `setEnvironment` should do the trick, which is far simpler :)

> (Btw, I also think that this is a good time to rethink #30418. IMHO rc files that generates are pretty unreadable.)

Wrapping a huge block in `if` without indentation makes it nonviable at least.
