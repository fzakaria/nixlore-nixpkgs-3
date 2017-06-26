From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: load default inputs and functions before setup hooks
Date: Mon, 26 Jun 2017 06:57:09 +0000
Message-ID: <26844.c310978278@nixpkgs.nixlore.dev>
In-Reply-To: <26844@nixpkgs.nixlore.dev>
References: <26844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26844#issuecomment-310978278
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see now some problems that I didn't realize when I suggested the changes.  I actually think it's a directly caused error.  (there are probably different xz versions on `$PATH` at once at that point)

The problem here is the order in variables like `$PATH`.  Currently we append in `addToSearchPathWithCustomDelimiter`, so the first input has the highest priority &ndash; in there we probably do want the first user input going first in `$PATH` and the last stdenv-induced package to go last.  However, the setup hook actions seem to make most sense to get run in "reverse" order, at least in the sense that stdenv hooks are run *before* user hooks.
