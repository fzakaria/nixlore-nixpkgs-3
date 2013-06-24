From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Default builder fixes
Date: Mon, 24 Jun 2013 14:26:02 +0000
Message-ID: <554.c19910060@nixpkgs.nixlore.dev>
In-Reply-To: <554@nixpkgs.nixlore.dev>
References: <554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554#issuecomment-19910060
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: what are your suggestions concerning $prefix then? I understood it the way that it's pointed to one of the outputs. And it seems to be used this way in multiple-outputs https://github.com/NixOS/nixpkgs/commit/53661fda.

It's not clear to me how propagatedBuildInputs should be set -- on all outputs, or only $out...

I would prefer to run the fixupPhase the same on all outputs (by default), as it makes perfect sense to have binaries in multiple outputs (e.g. each library in its output).

I hope we can agree on some version and merge it.
