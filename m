From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Meta refactor
Date: Tue, 31 Jan 2017 21:33:12 +0000
Message-ID: <22277.c276499424@nixpkgs.nixlore.dev>
In-Reply-To: <22277@nixpkgs.nixlore.dev>
References: <22277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22277#issuecomment-276499424
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch: if it's supposed to be this one
> \# Throw an error if trying to evaluate an non-valid derivation

that's now done inside `addMetaCheckInner`... and it's delayed to evaluating the name. (Your old PR did this when evaluating the builder, but that one's not evaluated at all during `nix-env -qa` by default.)
