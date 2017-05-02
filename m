From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nox: fix darwin build
Date: Tue, 02 May 2017 05:42:29 +0000
Message-ID: <25414.c298502180@nixpkgs.nixlore.dev>
In-Reply-To: <25414@nixpkgs.nixlore.dev>
References: <25414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25414#issuecomment-298502180
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That only works for pip, setuptools doesn't know about `--no-deps` and will try to download dependencies behind your back. I have a feeling the `dogpile.cache` update was only tested without sandboxing enabled in which case those missing test dependencies where downloaded during the build.
