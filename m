From: "asottile" <asottile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: 1.21.0 -> 2.4.0
Date: Thu, 21 May 2020 16:53:26 +0000
Message-ID: <88456.c632221138@nixpkgs.nixlore.dev>
In-Reply-To: <88456@nixpkgs.nixlore.dev>
References: <88456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88456#issuecomment-632221138
X-GitHub-Login: asottile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am going the opposite way of dropping `-mvirtualenv`: the `-mvenv` support was removed in pre-commit 2.4.0 and will not be supported moving forward (`language: python_venv` is now an alias to `language: python`).  `-mvenv` has quite a lot of downsides, notably: portability, cross language version support, environment setup speed, and install speed.  `-mvirtualenv` creates `venv`-compatible modules as of virtualenv 20.x so `venv` itself should be unnecessary.
