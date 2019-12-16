From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ripgrep-all: Doesn't explicitly reference dependencies such as zip/unzip and tesseract
Date: Mon, 16 Dec 2019 23:12:30 +0000
Message-ID: <75735.c566290716@nixpkgs.nixlore.dev>
In-Reply-To: <75735@nixpkgs.nixlore.dev>
References: <75735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75735#issuecomment-566290716
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The (known) missing dependencies are `tesseract`, `pdfpages`, `sqlite`, `tar`, `decompress`, and `zip`. Adding `tesseract` alone would likely increase the closure size of the package significantly.

Do users of ripgrep-all expect **all** of its supported adapters to be available? I'm assuming that on other distros, users install the dependencies for the adapters they want to use. I see a few possibilities:

1. Add the dependencies to support all the adapters.
2. Create a "full" package which features support for all the adapters.
3. Apply a patch which forces ripgrep-all to look for executable dependencies in `/run/current-system/sw/bin/`. This should allow users to install executable dependencies (like zip), similar to how they would do in other distros.

Pinging the maintainer @zaninime for insight.
