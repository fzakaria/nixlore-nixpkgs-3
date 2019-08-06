From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running `nixos-rebuild switch` twice can produce different results due to dependence on current system state
Date: Tue, 06 Aug 2019 09:17:10 +0000
Message-ID: <65803.c518585669@nixpkgs.nixlore.dev>
In-Reply-To: <65803@nixpkgs.nixlore.dev>
References: <65803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65803#issuecomment-518585669
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, you are right, `nix.nixPath` is a naughty child in our family. But this is more a problem of setup.

The core reason is that `nixos-rebuild` tool takes a few things from environment. See https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/impure.nix and https://github.com/NixOS/nixpkgs/blob/master/nixos/default.nix#L1-L3. We call these "impure variables", because they are quite implicit.

If you want true reproducibility, you should manage all impurities on your own. Luckily, the ones I've listed above are all of them: NIX_PATH (`nixpkgs` and `<nixos-config>`), nixpkgs config, nixpkgs overlays.

BTW, what you have described is already implemented for `nix.package` option - before building system we fetch the correct Nix package (whatever is defined in `configuration.nix`) and build system using that. But this method is fragile in some edge cases.

I'll change issue type to "question" then. People tried to fix the issue previously but failed https://github.com/NixOS/nixpkgs/pull/30399

PS. You can also make `nixos-rebuild` produce different results on each rebuild simply by inserting `builtins.currentTime` anywhere in derivation. I'm not sure if there is any Nix option which disables this builtin. Also, `system.activationScripts` can do any file I/O, even change `/etc/nixos/configuration.nix`.
