From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix method for dynamic resource allocation (CPU cores, PCI devices)?
Date: Tue, 24 Nov 2015 11:56:18 +0000
Message-ID: <11217.c159245333@nixpkgs.nixlore.dev>
In-Reply-To: <11217@nixpkgs.nixlore.dev>
References: <11217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11217#issuecomment-159245333
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In such cases this is what you could do:
1. find a software that does dynamic resource allocation
2. make it generate a minimal .nix with the new system
3. import that generated .nix, eventually manipulate it, and do the deployment

I think this is the best of the two worlds, minus the delay you have in deploying the new configuration.
