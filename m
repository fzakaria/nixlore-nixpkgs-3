From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix set-source-date-epoch-to-latest
Date: Mon, 25 Jan 2016 17:40:24 +0000
Message-ID: <12602.c174598375@nixpkgs.nixlore.dev>
In-Reply-To: <12602@nixpkgs.nixlore.dev>
References: <12602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12602#issuecomment-174598375
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like buildRubyGem overrides the unpackPhase so it might not be setting the sourceRoot in all the cases:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/ruby/build-ruby-gem/default.nix#L98-L125
I tried reasoning about the code but there is still too much context for me.
