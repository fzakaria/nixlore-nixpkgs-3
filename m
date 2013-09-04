From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice: split help/translation files into separate derivation
Date: Wed, 04 Sep 2013 16:53:07 +0000
Message-ID: <899.c23805431@nixpkgs.nixlore.dev>
In-Reply-To: <899@nixpkgs.nixlore.dev>
References: <899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/899#issuecomment-23805431
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer completely splitting the derivations for building help files. It's a process most likely not requiring much CPU power, it could be fixed-output with the same hash for all platforms, and even we could let users build it themselves (if it's so easy... I know that @edolstra wants to save space on hydra, and this would be gigabytes on every rebuild).

We can that create wrappers, as you suggest (which is very cheap).
