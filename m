From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing generated Emacs packages
Date: Tue, 27 Sep 2016 01:11:21 +0000
Message-ID: <18934.c249741118@nixpkgs.nixlore.dev>
In-Reply-To: <18934@nixpkgs.nixlore.dev>
References: <18934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18934#issuecomment-249741118
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this is just the way elisp works though? So not sure if much can be done about protecting against this if that's what you meant?

Yes, this is how Elisp works. Nix doesn't know that, so Nix will happily let you install two packages depending on different versions of a common dependency. As a result, bad things happen.
