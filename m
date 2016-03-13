From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Expose arguments provided by callPackage on the derivation.
Date: Sun, 13 Mar 2016 15:49:59 +0000
Message-ID: <13890.c195982590@nixpkgs.nixlore.dev>
In-Reply-To: <13890@nixpkgs.nixlore.dev>
References: <13890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13890#issuecomment-195982590
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As an alternative, we can delay the call to callPackage to __toString, …

I am not sure what you mean?  The use case is to extract all the derivation which are filled by `callPackage` when we reference the `default.nix` file of a package.  Using `__toString` at this stage will not work, as we need to be able to use the `originalArgs` of the dependencies as well, in order to make sure that we patch indirect uses of the package.
