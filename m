From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Expose arguments provided by callPackage on the derivation.
Date: Sun, 13 Mar 2016 16:15:00 +0000
Message-ID: <13890.c195988552@nixpkgs.nixlore.dev>
In-Reply-To: <13890@nixpkgs.nixlore.dev>
References: <13890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13890#issuecomment-195988552
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You cannot, and this qualify as a security issue if you are using the foo which is not fix, nor patched.

Currently the security model assumes that you are using `callPackage`, as this is what most of our packages do, and this does not require any `nix` feature.  Which I learn to not expect unless you can prove that you need it.

As mentioned in the `:TODO:` of the `patchUpdatedDependencies` function inside #10851, this is trivial to change in the future, as soon as we would have the proper `nix` builtins to do so.

In the mean time, let's not wait and let `nix` catch up on `nixpkgs`, like most of the builtins today.
