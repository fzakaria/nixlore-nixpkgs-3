From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reduce hydra errors
Date: Wed, 13 May 2015 15:13:14 +0000
Message-ID: <7830.c101711431@nixpkgs.nixlore.dev>
In-Reply-To: <7830@nixpkgs.nixlore.dev>
References: <7830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7830#issuecomment-101711431
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So as far as I can tell, that means either a) providing a means to add more structure to exceptions (I think it would be easiest to add a string coercion when a throw propagates up to the top level if it's not already there, and giving a way to access the exception in tryEval), or b) treating some class of errors (assertion failures, throws, or aborts) as ignorable. This PR + setting ignoreAssertionErrors in hydra would be b), let me know if you prefer a and I can see about updating nix's exception machinery.
