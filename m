From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] composer2nix and phpPackages.language-server: init at 5.4.6
Date: Tue, 06 Aug 2019 14:00:14 +0000
Message-ID: <58208.c518681911@nixpkgs.nixlore.dev>
In-Reply-To: <58208@nixpkgs.nixlore.dev>
References: <58208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58208#issuecomment-518681911
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Sorry about my absence and that it took so long to respond. It's not that I'm not interested in composer2nix, but I'm basically in the situation that I'm buried alive in huge piles of issues with all my projects (e.g. those of my daytime job, node2nix, Android stuff, disnix) and I'm (sort of) trying to manage my time in such a way that I can help resolving them.

The changes in the PR look mostly fine to me and I think there is little we need to change.

The only thing that is not entirely clear to me is how we can conveniently update the composer2nix infrastructure, whenever composer2nix changes? The build infrastructure is basically part of the composer2nix tool, and whenever that gets changed, we want to update the infrastructure in Nixpkgs as well. I don't think we want to maintain a fork of this functionality in Nixpkgs.

For `node2nix` (that I also maintain) I basically created a shell script that we run each time that we want to bump package versions or when node2nix itself needs to be upgraded: https://github.com/nixos/nixpkgs/blob/master/pkgs/development/node-packages/generate.sh

When we run the script the packages get regenered and the corresponding node-env.nix file (that contains the build infrastructure) gets updated as well. This allow us, for example, to instantly bump all NPM deployments when a new release of node2nix comes out.

I think to be able to manage PHP packages, it would be nice to have a similar mechanism. In the PR, I could not see that such a facility exists, so that when composer2nix gets updated we can get the Nixpkgs stuff updated as well in one go.

Maybe this is something that we have already though about, but I could not find it anywhere in the PR
