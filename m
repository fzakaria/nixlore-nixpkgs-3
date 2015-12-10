From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Redmine service fails to start
Date: Thu, 10 Dec 2015 10:17:07 +0000
Message-ID: <11560.c163566385@nixpkgs.nixlore.dev>
In-Reply-To: <11560@nixpkgs.nixlore.dev>
References: <11560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11560#issuecomment-163566385
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seem to be copying everything into the stateDir including the config and then change directory to the immutable package directory to run `rake db:migrate`. I don't know how that strategy can be successful. It would be best to generate a new derivation that includes both the original code and the correct config, and symlink the mutable directories like log/ to the stateDir.

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/redmine.nix#L200
