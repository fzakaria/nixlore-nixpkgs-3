From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-containers: add docs about nested containers
Date: Wed, 22 Apr 2020 19:05:19 +0000
Message-ID: <85746.c617971938@nixpkgs.nixlore.dev>
In-Reply-To: <85746@nixpkgs.nixlore.dev>
References: <85746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85746#issuecomment-617971938
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not just set defaultText?

Oh, I did not know about defaultText! Thank you for pointing that out. :-)

> Also, I'm like 80% sure this broke the `nixos-manual-combined` build.

How so? I cannot reproduce this error. (I'm using

    nix-build ./nixos --arg configuration '{ boot.isContainer = true; documentation.nixos.enable = true; documentation.enable = true; }' -A config.system.build

but am not completely sure that this test is sufficient.)
