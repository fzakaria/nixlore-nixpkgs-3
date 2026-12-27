From: "sini" <sini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.types, nixos/autorandr: fix merging of matrixOf types
Date: Sun, 27 Dec 2026 18:21:32 +0000
Message-ID: <589721.c8127282300@nixpkgs.nixlore.dev>
In-Reply-To: <589721@nixpkgs.nixlore.dev>
References: <589721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589721#issuecomment-8127282300
X-GitHub-Login: sini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227182132.6j24x2ZrUmfK74WNkeNfUA9XWXpOl-A1y5duMSoytSk@z>

I've reworked this PR and updated the title and description, it now targets the types directly instead of just isolating it to the affected autorandr module. 

It now adds elemTypeFunctorWith to lib.types; merging keeps a type's other parameters and returns null if they differ. matrixOf uses it for n and m, so a 3×3 and a 2×3 no longer merge.

@hsjobeki How does this look now?
