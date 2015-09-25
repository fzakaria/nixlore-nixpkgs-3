From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixTeX
Date: Fri, 25 Sep 2015 16:18:12 +0000
Message-ID: <287.c143266290@nixpkgs.nixlore.dev>
In-Reply-To: <287@nixpkgs.nixlore.dev>
References: <287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287#issuecomment-143266290
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fread2281: you used only stuff from inside the `texlive` attribute, right? Can you provide some test case(s).

@maxxk: sounds possible, but a nontrivial thing to implement, I think, so it won't be very soon (from me at least). Possible workarounds for now: create an env that can do all that you need (attribute maps can be unioned easily); or if it currently creates identical files, `nix-store --optimize` should hardlink them (though that's quite a sledge-hammer).

It's funny how a couple weeks ago we had ~1 GB granularity and now we would deal with ~5-20 MB per environment :-D (The sheer number of files, dirs and symlinks surely has its costs in meta-data as well.)
