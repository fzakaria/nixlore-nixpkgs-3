From: "airone01" <airone01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy: add all addons
Date: Wed, 28 Aug 2024 23:37:20 +0000
Message-ID: <14671.c2316411251@nixpkgs.nixlore.dev>
In-Reply-To: <14671@nixpkgs.nixlore.dev>
References: <14671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14671#issuecomment-2316411251
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@crabdancing 

- Use [`https://raw.githubusercontent.com/Nanotwerp/nixpkgs/caddy-rebase/pkgs/by-name/ca/caddy/package.nix`](https://raw.githubusercontent.com/Nanotwerp/nixpkgs/caddy-rebase/pkgs/by-name/ca/caddy/package.nix) instead of the one from the old PR for `package.nix`
- Rename `externalPlugins` to `caddyModules` in `configuration.nix` and remove `vendorHash`
- In `package.nix`, remove the argument for `caddyModules` from `withPlugins`, and move it to the top function arguments as `caddyModules ? []`

Now it should work. Again this is a hack.

Edit: this does not actually work if you use it in an overlay, but crabdancing made a nice flake (see comment below) which I'm using in my setup. **If you are coming from Google, Ignore my response above and head over to her flake, or wait for the PR to be merged 👍**
