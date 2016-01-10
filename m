From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs/NixOS jobset bloat
Date: Sun, 10 Jan 2016 17:35:36 +0000
Message-ID: <12203.c170373330@nixpkgs.nixlore.dev>
In-Reply-To: <12203@nixpkgs.nixlore.dev>
References: <12203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12203#issuecomment-170373330
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_I'm sorry for this off-topic._

Yes... normally you always first `nix-instantiate` and then `nix-store --realize` with *.drv passing from one to the other _through nix store_ &ndash; instead they could by default be handed over in a shared in-memory data structure (both tools are in c++ already). IIRC remote builds already do support some reduction around *.drv.
