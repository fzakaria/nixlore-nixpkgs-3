From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add the tool "nixos-typecheck" that can check an option declaration to:
Date: Mon, 14 Mar 2016 10:54:35 +0000
Message-ID: <13607.c196256863@nixpkgs.nixlore.dev>
In-Reply-To: <13607@nixpkgs.nixlore.dev>
References: <13607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13607#issuecomment-196256863
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp 
Thank you very much for reviewing that PR. It's highly appreciated!

So what I want to achieve is to make sure that all options of the module system are permanently checked to always have a 'type'. And if an option contains a derivation, it should also be checked to use 'defaultText' and 'literalExample' if a default or example is given.
The reason I wanted to tie such checks into the module system is to enforce that the module options are always fully specified. I think having that guarantee on the module options is important for external tools processing them.

So I don't know whether that approach is the best one, and I'm very open for any suggestions on how to ensure the options are fully specified.
