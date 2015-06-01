From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpdris2: fix version & locale directory
Date: Mon, 01 Jun 2015 15:03:49 +0000
Message-ID: <8106.c107560342@nixpkgs.nixlore.dev>
In-Reply-To: <8106@nixpkgs.nixlore.dev>
References: <8106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8106#issuecomment-107560342
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you explain why `nativeBuildInputs` is required here?  I know there's some confusing behavior in python packages related to `buildInputs` and `nativeBuildInputs`, but as far I'm aware `buildInputs` is the correct choice here.

Also, I don't believe setting `DATADIRNAME` in `makeFlags` has any effect.  The generated `Makefile` doesn't allow `DATADIRNAME` to be set from the environment.
