From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install --max-jobs 16 --cores 16 downloads sequentially
Date: Sat, 15 Jul 2017 15:53:43 +0000
Message-ID: <27400.c315543245@nixpkgs.nixlore.dev>
In-Reply-To: <27400@nixpkgs.nixlore.dev>
References: <27400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27400#issuecomment-315543245
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that if one output path references another, they won't be downloaded in parallel, but otherwise you should be getting `--max-jobs` downloads at once.

EDIT: I should've added that the downloaded TeX Live paths have basically no (inter-)dependencies.  (They're only put together during `texlive.combine`.)
