From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Remove huge packages
Date: Wed, 02 Jan 2019 10:01:59 +0000
Message-ID: <53092.c450824608@nixpkgs.nixlore.dev>
In-Reply-To: <53092@nixpkgs.nixlore.dev>
References: <53092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53092#issuecomment-450824608
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat if Hydra is main objection for IFD, than we can explicitly mark "no hydra" for IFD packages. And disable nixos test as well. We only have to assure, that `meta` is accessible without IFD, and this can be done with `mkDerivation` wrapper.

While for compiled languages (like Haskell) I see benefits of using Hydra builds VS compiling myself, for interpreted languages like JS/Python build cache isn't much required.
