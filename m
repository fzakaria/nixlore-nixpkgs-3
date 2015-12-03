From: "whiteley" <whiteley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chefdk: 0.4.0 -> 0.10.0
Date: Thu, 03 Dec 2015 19:25:48 +0000
Message-ID: <11439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11439
X-GitHub-Login: whiteley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to update this in it's current configuration but also I'd like to point out that I don't feel the average user installing this will be receiving what they expect. The `chef-dk` gem is installed but the downloadable packages for `chefdk` include many other packages as well.

The packages are created using the Chef omnibus tool as defined here:
https://github.com/chef/omnibus-chef/blob/master/config/projects/chefdk.rb

I'd like to work on more fully supporting this need but I'm not sure if it would need to be packaging each individual dependency separately or what. If so, that creates the additional problem of how to define the meta package that would pull in all the tools.

I tested this by installing with `nix-build` and running `knife` for some basic tasks without issue.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11439
base-commit: e5c344b7ef7be5c69509a4668813fa541dfdd724
