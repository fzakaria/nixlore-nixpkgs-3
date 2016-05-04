From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] connman: 1.31 -> 1.32
Date: Wed, 04 May 2016 08:29:11 +0000
Message-ID: <15196.c216783408@nixpkgs.nixlore.dev>
In-Reply-To: <15196@nixpkgs.nixlore.dev>
References: <15196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15196#issuecomment-216783408
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is it needed to add it to nativeBuildInputs or is this automatically done if it's used in the preConfigure phase

Adding to (native/propagated) build inputs adds it to `$PATH` and similar variables. Direct reference in a build phase is just a direct reference. Typically it's enough to just use build inputs.
