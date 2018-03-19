From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Rewrite meta-check.nix type checking logic.
Date: Mon, 19 Mar 2018 15:20:58 +0000
Message-ID: <37252.c374250409@nixpkgs.nixlore.dev>
In-Reply-To: <37252@nixpkgs.nixlore.dev>
References: <37252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37252#issuecomment-374250409
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure whether this is a good idea. It seems to add *another* type system, separate from the one used by the NixOS module system. And the existence of the latter is already kind of unfortunate because Nix is a DSL for package/configuration management, so if we need types, we should add them to the language, *not* add them as a library feature, since that will always be slow and have clumsy syntax.

Also such a major expansion to the Nixpkgs library should really go through an RFC.
