From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pure Python Proposal: add --no-deps to builder and set allow-hosts=None
Date: Thu, 22 Nov 2012 17:23:17 +0000
Message-ID: <185.c10640789@nixpkgs.nixlore.dev>
In-Reply-To: <185@nixpkgs.nixlore.dev>
References: <185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185#issuecomment-10640789
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- merge chaoflow/nixpkgs/py/pdb +1
- merge chaoflow/nixpkgs/py/pth-create and/or chaoflow/nixpkgs/py/pth-recursive? ... would be awesome. I can't remember exactly, but I have a feeling there was an issue with the ordering of the dependencies in the .pth file. At any rate, even if it's not 100%, it only adds functionality and shouldn't break anything, we can improve on it later.
- --no-deps: At the moment we're guessing that adding --no-deps will have the effect that no useful .pth file will be created. It would be nice if we can verify that, although a separate buildPythonPkgWithoutDeps is also OK.

I think it's already clear, but just to be explicit, before merging to nixpkgs/master we should let hydra build this on chaoflow/nixpkgs/python
