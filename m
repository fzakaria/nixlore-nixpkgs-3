From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Release quality 17.09
Date: Sun, 12 Nov 2017 17:27:49 +0000
Message-ID: <31045.c343752916@nixpkgs.nixlore.dev>
In-Reply-To: <31045@nixpkgs.nixlore.dev>
References: <31045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31045#issuecomment-343752916
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> one could setup a canary machine that compares pixels

I don't think that will work reliably without repeated maintenance.  There isn't one way to render fonts, and freetype+fontconfig do change the (default) rendering a bit, from time to time.  Still, if someone was manually checking it whenever it changed and somehow was building up a database of acceptable renderings... it might work well and it would be better QA, yes.  (It's not high on _my own_ priority list, but why not have them.)

BTW, we do have some VM tests with OCR, screenshotting, etc.  The VM tests aren't very resource-efficient, and some are planned to be migrated to containers, but **everyone is welcome to write more tests** and submit in PRs.  I'm certain we can accommodate reasonable ones on Hydra (for "free" SW at least).
