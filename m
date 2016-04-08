From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RFC: remove node packages
Date: Fri, 08 Apr 2016 08:33:40 +0000
Message-ID: <14532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14532
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had a look at `node-packages-generated.nix`. While I didn't go through every single package basically any package that I picked out was utterly outdated. I sure hope nobody is relying on those packages and so I currently see little value in having those.

In https://github.com/NixOS/nixpkgs/issues/13103#issuecomment-186148878 @svanderburg comments:

> The only NPM packages that should be in Nixpkgs IMO are:
> - Command-line utilities/end-user programs
> - Library packages that are dependencies of non-NPM packages

**I would thus suggest** to do exactly that: remove most of `node-packages.json` leaving only what falls into one of the two categories above.

It is too bad that interfacing with npm is such a flakey business so the integration cannot be automated further to allow for up to date packages with less manual work. Which is exactly the reason why the scope of included node packages should be limited.

I'm happy to provide a PR if this OK with everyone. 

/cc @zimbatm @lo1tuma

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14532
