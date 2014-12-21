From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules: Add mkSinkUndeclaredOptions.
Date: Sun, 21 Dec 2014 14:22:11 +0000
Message-ID: <5421.c67771874@nixpkgs.nixlore.dev>
In-Reply-To: <5421@nixpkgs.nixlore.dev>
References: <5421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5421#issuecomment-67771874
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman 
The use case is to have _one_ module which is refining its backend options based in the module set in which it is used.  This implies that we do not have to query what each module set provide and just assume that they are capable of providing the service that they claim.

This new type of option is made to accept anything, and thus avoid the "option is defined but not declared" error messages.
