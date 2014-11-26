From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell creates invalid store paths which is inconsitent with nix-build behavior
Date: Wed, 26 Nov 2014 12:05:41 +0000
Message-ID: <5132.c64595086@nixpkgs.nixlore.dev>
In-Reply-To: <5132@nixpkgs.nixlore.dev>
References: <5132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5132#issuecomment-64595086
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah perfect. This is exactly the sub-command I was looking for yesterday. Thanks for the very quick answer. 

I understand indeed the concept that it may have been explicitly designed that way. However, I was
under the impression as you confirmed that there was a way to explicitly bypass this security:
otherwise, why create a link to the store at all. Happy to know this is possible.

Just for my own understanding and maybe that of others:

Could there also be others undocumented feature with nix-build to allow incremental builds? 
1. Using `nix-build`, I see you can specify `-K` to preserve the temporary directory in cases of 
   failure but then, you actually loose it in cases of success. I was thinking about something like the 
   explicit specification of a persistent location for the working directory + an explicit way to specify the 
   phases to use after initial build (could be even more specific with a `--incremental` option).
2. Are there easy ways (specific or unspecific to the the haskell / cabal workflow) using `myEnvFun`
   to bridge the gap between developing / testing an _observed module_ in isolation and its installation (see original comment for specific meaning) so that its complete interaction with other modules in the
   _env_ is also testable?
