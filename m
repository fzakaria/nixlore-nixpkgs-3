From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell lens: don't run doctests
Date: Sat, 27 Jun 2015 10:23:26 +0000
Message-ID: <8523.c116001657@nixpkgs.nixlore.dev>
In-Reply-To: <8523@nixpkgs.nixlore.dev>
References: <8523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8523#issuecomment-116001657
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might want to have all builds depend on an unchecked version and add a separate checked version to catch problems on Hydra. That way you can relatively easily satisfy both objectives IMHO.

EDIT: we're doing this with glib, but the reason there is that checks need many extra dependencies, and some of them even depend on glib transitively IIRC.
