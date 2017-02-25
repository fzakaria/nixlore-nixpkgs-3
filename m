From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can we make it easier to make a derivation with no source?
Date: Sat, 25 Feb 2017 23:56:44 +0000
Message-ID: <23099.c282521649@nixpkgs.nixlore.dev>
In-Reply-To: <23099@nixpkgs.nixlore.dev>
References: <23099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23099#issuecomment-282521649
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can also configure what [`phases`](http://nixos.org/nixpkgs/manual/#sec-stdenv-phases) should run for a derivation, but I think using a noop for the unpackPhase is generally a better solution. eg. `phases = [ "installPhase" "fixupPhase" ];`
