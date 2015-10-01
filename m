From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IPython notebook, no longer working
Date: Thu, 01 Oct 2015 16:33:42 +0000
Message-ID: <10169.c144780813@nixpkgs.nixlore.dev>
In-Reply-To: <10169@nixpkgs.nixlore.dev>
References: <10169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10169#issuecomment-144780813
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess you installed only `python27Packages.ipython` and not `python27Packages.notebook`. Since IPython 4.0 IPython has been split in multiple packages. The notebook is now in  `python27Packages.notebook`. If you want to have the notebook, and run Python in it, you need to install both, e.g. `nix-shell -p python27Packages.ipython python27Packages.notebook`
