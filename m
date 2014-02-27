From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add jenkins continuous integration server and user.
Date: Thu, 27 Feb 2014 18:18:21 +0000
Message-ID: <1831.c36273051@nixpkgs.nixlore.dev>
In-Reply-To: <1831@nixpkgs.nixlore.dev>
References: <1831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1831#issuecomment-36273051
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are few requirements that I've found can nicely be resolved by providing a jenkins user with a fixed environment:
1. Providing a homogeneous environments between master and slave.
2. SSH into a slave to run a test manually for investigation of an issue. 
3. Additional services that need to run under the same environment.
4. Supporting test processes that require a login shell and full user.

Similarly is if some test procedures require specific properties for the jenkins user: Take, for instance, running virtualbox based tests. This would require the jenkins user to be in the vboxusers group.

This patch does not actually correctly implement this IMO. The jenkins user profile is not fixed. The test environment is the packages exposed to the service plus a mutable jenkins user profile. I consider that a bug and would be curious how to solve it. However, I think the current interface is, more or less, consistent with this goal.

An example use of this module is here:
- https://github.com/coreyoconnor/nix_configs/blob/master/jenkins-master.nix
- https://github.com/coreyoconnor/nix_configs/blob/master/jenkins-node.nix

This sets up the environment for a jenkins system for verifying the UI of a deploy to a virtualbox test system. To achieve this I needed to customize the jenkins user and test environment in a way that I don't think is generally applicable.

Jenkins is applicable to all sorts of non-nix based processes. So there is an extra requirement here: Support non-nix based CI/CD processes. Locking down the jenkins user profile has been how I've supported both nix based and non-nix without many issues. Nix based still have the nix tools available. Non nix based have a well defined and (mostly) fixed environment.

As for multiple modules: I dunno! I figured multiple modules were the style. Though having to register each one individually seems excessive... Merge?
