From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why don't apple_sdk frameworks use __propagatedImpureHostDeps?
Date: Fri, 11 Oct 2019 23:54:15 +0000
Message-ID: <67166.c541259029@nixpkgs.nixlore.dev>
In-Reply-To: <67166@nixpkgs.nixlore.dev>
References: <67166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67166#issuecomment-541259029
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into this and the frameworks actually already have `__propagatedImpureHostDeps` defined, it's just that this doesn't propagate because they're not propagated dependencies.

My guess is the logic for propagating the `__propagatedImpureHostDeps` itself is wrong, though I'm having a hard time tracing through it because I don't have a good grasp on the various build input types.
