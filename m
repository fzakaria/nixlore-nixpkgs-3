From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: Emacs Packages
Date: Tue, 26 May 2015 14:15:51 +0000
Message-ID: <7986.c105539018@nixpkgs.nixlore.dev>
In-Reply-To: <7986@nixpkgs.nixlore.dev>
References: <7986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7986#issuecomment-105539018
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hmm. I still think it kinda is, if one applies overrides before instantiating callPackage.
> 
> I think we're talking about different things. You're talking about overriding one package in the collection so the other packages in the collection see the overridden version. I'm talking about overriding one package in an isolated way--for example, upgrading one of its dependencies without upgrading that dependency for the in the rest of the collection. The most important feature is the ability to override `mkDerivation`; that lets us inject arbitrary modifications into the generated packages: patches, extra phase hooks, etc.

Ah, okay. Then I only suggest doing this change for the currently existing packages as a separate commit.
