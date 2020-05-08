From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/znapzend: Use generic mbuffer path
Date: Fri, 08 May 2020 20:29:25 +0000
Message-ID: <87280.c626006570@nixpkgs.nixlore.dev>
In-Reply-To: <87280@nixpkgs.nixlore.dev>
References: <87280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87280#issuecomment-626006570
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It will have worked previously if both source and target had the same mbuffer in the Nix store, which can happen (though probably unlikely).

What I'm suggesting now though is to see if just using `mbuffer` will work, hopefully znapzend will look up the binary in `PATH` then, which would be system-agnostic
