From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: use system `libffi`
Date: Mon, 04 Feb 2019 20:42:25 +0000
Message-ID: <55208.c460405170@nixpkgs.nixlore.dev>
In-Reply-To: <55208@nixpkgs.nixlore.dev>
References: <55208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55208#issuecomment-460405170
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti OK. I'll port this work on others GHC versions soon.

However I'm starting to be afraid and I wonder if I had not done a mistake. @angerman forced ghc to use an internal copy of `libffi` because of build issues with `libffi-3.2` (the one in `nixpkgs`). See discussion here: https://github.com/libffi/libffi/issues/296

Some distributions (such as debian testing) are packaging `libffi-3.3rc0`. The release is schedule since a long time, but nothing happened.

@angerman, I'm having issues understanding what I may have broke with this change. Is that a specific setup not handled by nixpkgs yet, or on an unreleased version of ghc, or did I broke something important?
