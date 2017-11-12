From: "FireyFly" <FireyFly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Package hexd and pixd
Date: Sun, 12 Nov 2017 20:50:49 +0000
Message-ID: <31567.c343766585@nixpkgs.nixlore.dev>
In-Reply-To: <31567@nixpkgs.nixlore.dev>
References: <31567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31567#issuecomment-343766585
X-GitHub-Login: FireyFly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I made some changes to use the (newly released 😄) 1.0.0 releases of the two tools, but kind-of expected I might have to change the hashes too... however, when I try to build the derivations after making changes to them, I simply get `nix-build` printing the path to the old derivation's output... even though the version changed, and the path has the old version in it!

I'm not entirely sure how to properly rebuild the derivations, what am I missing here? (For future reference/my own learning, if nothing else!)

    % nix-build -A hexd
    /nix/store/2q8wasr5zxn1cfp9jpgrfy3nd8clrcvq-hexd-2017-11-12
    % grep 'version =' pkgs/tools/misc/hexd/default.nix 
      version = "1.0.0";
