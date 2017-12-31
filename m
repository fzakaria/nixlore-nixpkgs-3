From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stdenv: perform checks only when evaluating .drv and .out
Date: Sun, 31 Dec 2017 09:48:30 +0000
Message-ID: <33057.c354594771@nixpkgs.nixlore.dev>
In-Reply-To: <33057@nixpkgs.nixlore.dev>
References: <33057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33057#issuecomment-354594771
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A temporary option I see, __without__ the need to change nix, is to drop showing the `name` attribute along with the attribute names in #32424 (and finish the intent of #22277 in some way).  EDIT: well, we might e.g. make stdenv export `meta.name` without doing the checks while keeping `.name` guarded...
