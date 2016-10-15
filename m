From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing Darwin packages
Date: Sat, 15 Oct 2016 06:17:39 +0000
Message-ID: <18067.c253965833@nixpkgs.nixlore.dev>
In-Reply-To: <18067@nixpkgs.nixlore.dev>
References: <18067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18067#issuecomment-253965833
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using sandboxing for a little while now; it's really essential for avoiding "works for me" problems. The killer about fixing it in nixpkgs is that changing the sandbox definition there requires rebuilding everything. It's not that onerous to run `sandbox-exec -f nix.sb -- nix-build ...`, but it might be nicer if such ad hoc sandboxing was offered by the nix command line tools themselves.
