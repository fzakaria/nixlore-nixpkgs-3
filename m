From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackagesNg: remove old, overlapping emacs package declarations
Date: Fri, 04 Mar 2016 15:45:59 +0000
Message-ID: <13376.c192328777@nixpkgs.nixlore.dev>
In-Reply-To: <13376@nixpkgs.nixlore.dev>
References: <13376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13376#issuecomment-192328777
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems to work out, and FWIW, I think this would make for a good transition.

It should always work because the package sets are [rigged](https://github.com/NixOS/nixpkgs/blob/master/lib/customisation.nix#L176) to have consistent dependencies. I'm not sure it would make a good transition strategy: we need to override the derived expressions from the custom build steps in the hand-rolled expressions, but demoting the hand-rolled expressions simply removes the customized versions.
