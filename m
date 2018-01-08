From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove myEnvFun
Date: Mon, 08 Jan 2018 07:11:10 +0000
Message-ID: <18315.c355895770@nixpkgs.nixlore.dev>
In-Reply-To: <18315@nixpkgs.nixlore.dev>
References: <18315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18315#issuecomment-355895770
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I can build all the dependencies with a single `nix-build` call, then I should be able to copy the closure of that output derivation to the other Mac directly. It adds one more step, but that's not insufferable, since I already have to run three commands (`nix-env -u`, `darwin-rebuild switch`, `home-manager switch`).

So, as long as I have a way to keep all the dependencies updated and copied `en masse`, and then easily produce aggregated environments, I suppose I can relax my clawed fingers from grasping myEnvFun so tightly.
