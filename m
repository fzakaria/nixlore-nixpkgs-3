From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A mechanism to make configuration assertions about NixOS configurations
Date: Thu, 24 Dec 2015 13:14:21 +0000
Message-ID: <11911.c167108016@nixpkgs.nixlore.dev>
In-Reply-To: <11911@nixpkgs.nixlore.dev>
References: <11911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11911#issuecomment-167108016
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> High-level things that would be nice:
> - A collection of predicates (functions returning booleans or possibly error messages) that I can run against a module or collection of them, along with a scope to apply them
> - A mechanism for telling me specifically what is failing the predicates
> - A way of packaging up (and abstracting over) sets of predicates so that we can share and name groups of predicates for common needs
> - No way for modules to override these predicates (unlike most NixOS module stuff which can be changed from anywhere)

I am not completely sure what you ask for, can you provide examples of what you might want it to look like?

Would it make sense to have predicates as option declarations?  Each module which opt-in has to register a list of inputs for the predicates.
