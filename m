From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Wed, 04 Jan 2017 18:08:43 +0000
Message-ID: <21268.r15158519@nixpkgs.nixlore.dev>
In-Reply-To: <21268@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#pullrequestreview-15158519
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

They are a lot of changes here, I only commented on the main pain point.

I think this is a good idea to isolate a stdenv stages as layer functions `self: super: ...`, but I do not think that stacking `overridePackages` calls makes it cleaner.

Currently, the bootstrapping of stdenv is made by recursively going into the set of all packages, and patching their recipes to accommodate for static linking with the previous stages.

Instead, I think we should include all stdenv adapters in the existing fix-point.  By doing so, this would actually help the security-update branch at patching changes which are part of the bootstraping stdenv, such as the libc.
