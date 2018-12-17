From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Major tesseract improvements
Date: Mon, 17 Dec 2018 19:19:11 +0000
Message-ID: <52379.c447965342@nixpkgs.nixlore.dev>
In-Reply-To: <52379@nixpkgs.nixlore.dev>
References: <52379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52379#issuecomment-447965342
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>If we use the `weechat` approach we're back to `tesseractWithoutData`, now called `tesseract-unwrapped`.

Well, yes.

>What about just adding a `tesseractWithoutData` arg to the tesseract package function, and also exposing `tesseractWithoutData` via `passthru`?

I am separately not sure if using unwrapped (or `tesseract.tesseract`) is better for the public interface, given what other packages do.

>k2pdfopt is the only place in nixpkgs where `tesseract.overrideAttrs` is used. It could adapted to a similar style:

Indeed.
