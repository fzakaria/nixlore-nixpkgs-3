From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Is that a bug in fetchurl/builder.sh?
Date: Wed, 07 Oct 2015 07:50:44 +0000
Message-ID: <10260.c146104532@nixpkgs.nixlore.dev>
In-Reply-To: <10260@nixpkgs.nixlore.dev>
References: <10260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10260#issuecomment-146104532
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The whole definition of `$curl` is quoted, so the difference is whether we get a newline in that variable or not. I don't think that changes the invocations we have there, but it's better to fix anyway. We've had this "problem" for five years 952bc80b4d96.
