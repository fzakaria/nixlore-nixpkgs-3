From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: easier detection of mass rebuilds
Date: Sun, 21 May 2017 13:17:32 +0000
Message-ID: <19045.c302936191@nixpkgs.nixlore.dev>
In-Reply-To: <19045@nixpkgs.nixlore.dev>
References: <19045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19045#issuecomment-302936191
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I have a better WIP implementation now (reference above).  It's simple bash+nix, and it should fix problems like #7304.  **Feedback welcome.**  (and ideas on how to plug it into our Travis, etc.)

Example usage:
```
$ maintainers/scripts/rebuild-amount.sh master HEAD
Estimating rebuild amount by counting changed Hydra jobs.
   8366 x86_64-darwin
  14456 x86_64-linux
```
