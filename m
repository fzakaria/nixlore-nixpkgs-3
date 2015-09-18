From: "CestDiego" <CestDiego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-url: URLs containing special characters are not supported
Date: Fri, 18 Sep 2015 19:01:26 +0000
Message-ID: <6165.c141536444@nixpkgs.nixlore.dev>
In-Reply-To: <6165@nixpkgs.nixlore.dev>
References: <6165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6165#issuecomment-141536444
X-GitHub-Login: CestDiego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat nix-prefetch-url doesn't have a parameter for that and that's because that saves the downloadied item into the nix store with a predefined hash prepended. maybe we could sanitize the filename so that the new generated output file in the nix store replaces `spaces` with `-` (dashes) ?
