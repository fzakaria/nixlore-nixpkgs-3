From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Certain paths don't link if multi outputs are used
Date: Thu, 25 Jul 2019 08:06:25 +0000
Message-ID: <65325.c514942523@nixpkgs.nixlore.dev>
In-Reply-To: <65325@nixpkgs.nixlore.dev>
References: <65325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65325#issuecomment-514942523
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think GNU info's `dir` index is not relevant to the issue. The point is, that the `.info` files from the package are not even linked to the profile at the expected location (`~/.nix-profile/share/info/`) **only when the output is split**. A 'proof' for that is that I **can** run `info <program>` for packages that provide a `.info` file in their single output's `$out/share/info/` (e.g package `octave`).

I'll summarize:

- If a package has multiple outputs and one of them is `"info"`, `nix-env -iA <package>.info` doesn't link the `.info` files `~/.nix-profile/share/info`.
- On the other hand, if a package has only `"out"` output, the `.info` files are linked O.K.
