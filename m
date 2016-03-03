From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restrict nixpkgs
Date: Thu, 03 Mar 2016 13:39:54 +0000
Message-ID: <13625.c191764019@nixpkgs.nixlore.dev>
In-Reply-To: <13625@nixpkgs.nixlore.dev>
References: <13625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13625#issuecomment-191764019
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I'm mostly interested in having a guideline of what can be accepted in nixpkgs/nixos. oraclejdk was accepted while another was not when the expressions are similar.

Some examples of rules describing what can't be allowed:
- Fetching unfree binaries without using requireFile from file hosts such as dropbox
- Using sources only targeted for unsupported platforms (Windows?)

And some obvious:
- Packages containing malicious code
- Bad code standard

Yes adding user repositories is already supported, one can use nix-channel or ~/.nixpgs/config.nix. But the way is set up now is that a top-level attr needs to call the packages. This makes it less convenient to move some expressions to another repository. Another issue suggested that the directory structure can be flattened, this would help a bit.
