From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetype: disable patent-encumbered code by default
Date: Wed, 26 Mar 2014 17:54:28 +0000
Message-ID: <2020.c38717160@nixpkgs.nixlore.dev>
In-Reply-To: <2020@nixpkgs.nixlore.dev>
References: <2020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2020#issuecomment-38717160
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **Unfree licenses**: I think the current only meaning of `license = "unfree"` is that Hydra.nixos.org doesn't build it (and thus doesn't distribute it). That's why it's used for that purpose, and IMO redistribution restrictions is what matters most for us in nixpkgs (note that currently `nix-copy-closure` and similar don't take this into account). EDITed not to claim incorrect stuff, thanks @edolstra.
- **Other problems**: This reminds me... I think Hydra has binaries for many other problematic packages and stuff depending on them. For example libdvdcss -- distributing such "circumvention tools" might be a problem in much wider range of countries, including EU ones. http://en.wikipedia.org/wiki/Anti-circumvention
- Nix(os) is **no legal entity**, so the problem would probably fall down to the university running Hydra (a nice repayment for their support). Moreover, @shlevy mentioned none of the most active developers is employed by that university anymore (!)
- **Suggested solutions**: is it even legal (worldwide) to distribute nixpkgs? If it's a tool that creates (downloads and builds) law-breaking code? In any case, I don't think we are truly fit to decide by ourselves what is and what isn't legal to distribute (worldwide). If we want to be safe, I can only think of adopting decisions made by some companies that take this seriously (e.g. suse AFAIK).
