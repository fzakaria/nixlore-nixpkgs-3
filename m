From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-manager-qt: build using Qt mkDerivation
Date: Wed, 28 Aug 2019 16:34:49 +0000
Message-ID: <67613.c525823870@nixpkgs.nixlore.dev>
In-Reply-To: <67613@nixpkgs.nixlore.dev>
References: <67613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67613#issuecomment-525823870
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though I'm wondering this, does the shebang get corrected before it gets embedded?
> If not that would introduce an impurity relying on python being in the environment.

I don't think the shebang is in any way relevant, since the file is never unpacked on disc for a shell to consume. It is directly called by the embedded interpreter.
