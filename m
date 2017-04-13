From: "ahmedtd" <ahmedtd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs complains about missing arch-dependent data dir
Date: Thu, 13 Apr 2017 05:25:02 +0000
Message-ID: <24445.c293785036@nixpkgs.nixlore.dev>
In-Reply-To: <24445@nixpkgs.nixlore.dev>
References: <24445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24445#issuecomment-293785036
X-GitHub-Login: ahmedtd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `makeWrapper` is getting invoked on the _directory_ `/libexec/emacs`, and happily trying to produce a nonsense wrapper script for it.  The directory itself gets renamed to `.emacs-wrapped`.
