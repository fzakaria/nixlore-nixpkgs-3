From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Major tesseract improvements
Date: Mon, 17 Dec 2018 19:12:51 +0000
Message-ID: <52379.c447963357@nixpkgs.nixlore.dev>
In-Reply-To: <52379@nixpkgs.nixlore.dev>
References: <52379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52379#issuecomment-447963357
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we use the `weechat` approach we're back to `tesseractWithoutData`, now called `tesseract-unwrapped`.

What about just adding a `tesseractWithoutData` arg to the tesseract package function, and also exposing `tesseractWithoutData` via `passthru`?
That would make your above example
```
tesseract.override { tesseractWithoutData = tesseract.tesseractWithoutData.override {…}; }
```
work with minimal effort.

k2pdfopt is the only place in nixpkgs where `tesseract.overrideAttrs` [is used](https://github.com/NixOS/nixpkgs/blob/ace1f064e865fc9e8946da7635ad3229c866ea2c/pkgs/applications/misc/k2pdfopt/default.nix#L78). It could adapted to a similar style:
```
tesseract_modded = tesseract.override {
  tesseractWithoutData = tesseract.tesseractWithoutData.overrideAttrs (attrs: {…})
}
```
