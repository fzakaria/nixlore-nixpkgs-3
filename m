From: "bsima" <bsima@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-opengl: fix dynamic loading of libraries
Date: Tue, 24 Nov 2020 03:23:02 +0000
Message-ID: <87281.c732621099@nixpkgs.nixlore.dev>
In-Reply-To: <87281@nixpkgs.nixlore.dev>
References: <87281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87281#issuecomment-732621099
X-GitHub-Login: bsima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> >#88720 fixes the problem with the GUILE_LOAD_COMPILED_PATH
>
> So this PR would be redundant if the linked on would be merged?

I think you would still need to add `buildInputs = [ libGL glue freeglut ];` even if the other PR is merged.

>  I'm trying to package inspekt3d (https://gitlab.com/kavalogic-inc/inspekt3d/), and spotted this problem

@KoviRobi: I too am trying to package inspekt3d and ran into this problem. I am willing to help out to get this merged and eventually get inspekt3d packaged.
