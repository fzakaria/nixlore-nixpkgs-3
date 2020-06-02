From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why don't apple_sdk frameworks use __propagatedImpureHostDeps?
Date: Tue, 02 Jun 2020 23:55:28 +0000
Message-ID: <67166.c637873312@nixpkgs.nixlore.dev>
In-Reply-To: <67166@nixpkgs.nixlore.dev>
References: <67166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67166#issuecomment-637873312
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix 2.3.5 has largely obsoleted this by simply adding `/System/Library/Frameworks` and `/System/Library/PrivateFrameworks` to the default sandbox paths on macOS. The downside is this means all system frameworks are accessible without being declared as dependencies. So in the long run it would still be better to fix the frameworks to use `__propagatedImpureHostDeps` and remove them from the default sandbox paths.
