From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Additional CA trust certificates to be used in other packages
Date: Fri, 16 Feb 2018 08:24:43 +0000
Message-ID: <34855.c366171650@nixpkgs.nixlore.dev>
In-Reply-To: <34855@nixpkgs.nixlore.dev>
References: <34855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34855#issuecomment-366171650
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can't directly access nixos attributes from within nixpkgs.  There's a problem in portability, as packages don't have to run on nixos, and CA stores are on different locations in different distributions.  I suppose using system CA list is the best theoretical approach in most cases, but I'm not aware of a good general solution (I didn't look too hard).

As you can see e.g. in manual for `security.pki.certificates`, the nixos module is implemented in `<nixpkgs/nixos/modules/security/ca.nix>`.
