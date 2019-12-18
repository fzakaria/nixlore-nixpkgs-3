From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env -qa shows unfree software
Date: Wed, 18 Dec 2019 07:59:03 +0000
Message-ID: <74622.c566920766@nixpkgs.nixlore.dev>
In-Reply-To: <74622@nixpkgs.nixlore.dev>
References: <74622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74622#issuecomment-566920766
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing `nix-env -i` is correct IMO; the problem is that it's silent, as it should fail and show the exception text.  In 19.03 this aspect works correctly for me (nix-env 2.3).

EDIT: when/after fixing this, we would better write a test and make sure it really blocks releases (at least major ones).  Such complex properties are easy to overlook.
