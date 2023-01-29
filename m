From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: introduce a patches file in <pkg>/nix-support/
Date: Sun, 29 Jan 2023 14:50:19 +0000
Message-ID: <61974.c1407683933@nixpkgs.nixlore.dev>
In-Reply-To: <61974@nixpkgs.nixlore.dev>
References: <61974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61974#issuecomment-1407683933
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is assuming a very Nix expression driven world, but Nix store is a lower level primitive that can be used in more contexts than simply Nix expressions IMHO.

I can't imagine how you'd arrive at output paths in any other way than Nix expressions outside of highly experimental tooling. (well, other than using GUIX); not something you'd do in a productive environment that cares about security enough to warrant checks.

> not all tooling is going to understand how to derive this information from Nix expressions

If you care about security at all, you should teach the tooling how to get the info from Nix expressions or use better tooling.

> having them as part of derivations is a neat way to make them understandable for "simple tooling" (scanners, compliance, etc.).

Good point.

I'm not against optional support for this sort of thing. If you are forced to use bad tooling for security audits etc., there's no other way. I'd be fine with an opt-in flag to store patches, SBOM or whatever lesser source information in the output.

Not on my machine though please. I don't need thousands of useless patches in my closure.
