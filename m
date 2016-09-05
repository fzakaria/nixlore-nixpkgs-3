From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build useful docker images on OS X (darwin)
Date: Mon, 05 Sep 2016 19:18:43 +0000
Message-ID: <16696.c244801525@nixpkgs.nixlore.dev>
In-Reply-To: <16696@nixpkgs.nixlore.dev>
References: <16696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16696#issuecomment-244801525
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garbas there's no reason for a specific assertion. If a package is not supported on darwin there's little I can do, and I don't want to add extra friendly magic error messages. It's quite clear there, linux-pam is not supported. Yet, it's perfectly possible to build images on OS X without involving PAM stuff, pretty limited but possible.

@jml The main difference between our dockerTools and docker itself is that with dockerTools we take advantage of Nix build artifacts **outside** of the container. That means linux-pam is supposed to be available on OS X, which isn't the case obviously. While Docker builds its stuff **within** the container.
