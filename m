From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkIf is broken, modules get unexpected arguments
Date: Mon, 20 Apr 2015 21:48:01 +0000
Message-ID: <7488.c94577414@nixpkgs.nixlore.dev>
In-Reply-To: <7488@nixpkgs.nixlore.dev>
References: <7488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7488#issuecomment-94577414
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I did not caught this before, but the problem is that `packagesOverrides` is not an option, but at attribute within the `nixpkgs.config` option.

`mkIf` is a function which is processed within options and within the type of the options when it is specified.  So to solve this issue, you should move the `mkIf` to the `nixpkgs.config` line.

This behaviour is unfortunately expected and should never have been accepted, even before commit 05e8a48.  Then I admit the error message is terrible.
