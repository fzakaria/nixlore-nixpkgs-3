From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxqt.libqtxdg: 3.3.1 -> 3.4.0
Date: Tue, 29 Oct 2019 11:48:13 +0000
Message-ID: <72182.c547382566@nixpkgs.nixlore.dev>
In-Reply-To: <72182@nixpkgs.nixlore.dev>
References: <72182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72182#issuecomment-547382566
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This fails to build on darwin. Should any of these packages really have `platforms.unix`?

It seems that `mariadb-connector-c` is what fails on darwin, and as a consequence `qtbase` also fails, making this package also to fail. Is that enough to justify restricting it to the linux platform?

That would prevent having some applications (like `screengrab`) that depend on `libqtxdg` to be available in other platforms.
