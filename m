From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Read only nix store coupled with NPM global installations
Date: Mon, 28 Jul 2014 11:49:43 +0000
Message-ID: <3393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3393
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you have a readonly `/nix/store`, and you try `npm install -g X`, it fails because npm tries to install its global packages into its prefix which is set to `/nix/store/....node-X.X.X/`.

I know that you can install global node packages using `nix-env -i 'node-whatever'`, but is this "non-functionality" intended? (if so it would be great to document these things, it changes the workflow of a lot of programming environments)

I'm thinking that Nix makes a lot of global mutability impossible, but then without global installations, Nix would have to maintain a list of node packages that anyone would ever want, and multiply that by every other programming language with "global" packages.

If Nix + Npm2Nix is intended to be able to replace NPM, and thus become the **one true package manager**, then wouldn't Nix need to support local installations in the same vein as NPM's node_modules, and PHP Composer's vendor directory?

One more thing, there's a possibility that one could install global node_modules in the home directory outside of the immutable `.nix-profile`. http://nodejs.org/api/modules.html#modules_loading_from_the_global_folders

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3393
