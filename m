From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why don't apple_sdk frameworks use __propagatedImpureHostDeps?
Date: Wed, 27 Nov 2019 05:45:35 +0000
Message-ID: <67166.c558939272@nixpkgs.nixlore.dev>
In-Reply-To: <67166@nixpkgs.nixlore.dev>
References: <67166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67166#issuecomment-558939272
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The propagation as it's implemented currently is definitively wrong. And no, derivations *should not* be putting frameworks in `propagatedBuildInputs`, because a library depending on a framework should not make that framework available to any other derivations that depend on the library. That would be wrong.
