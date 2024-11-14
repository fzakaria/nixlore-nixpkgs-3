From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ROS packaging
Date: Thu, 14 Nov 2024 12:32:26 +0000
Message-ID: <11713.c2476239578@nixpkgs.nixlore.dev>
In-Reply-To: <11713@nixpkgs.nixlore.dev>
References: <11713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11713#issuecomment-2476239578
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @lopsided98 that moving everything to nixpkgs is overkill, at least at this time. My experience is that ROS, especially ROS 2, is full of various bugs and quick iteration in fixing these bugs (preferably upstream) is useful. ROS is released every few weeks and keeping us with that in nixpkgs would be difficult (unless you're a dedicated nixpkgs committer).

That is not to say, that iterating in **nix-ros-overlay** is currently super fast. But that's IMHO caused by lack of reviewers. My experience with @lopsided98 maintenance of the overlay is that if PRs are properly reviewed he merges them pretty quickly. To make the progress even faster, I've setup a [public Hydra instance](https://hydra.iid.ciirc.cvut.cz/project/nix-ros-overlay) that builds the overlay and everybody can see the current status. And I have plans to also add buildbot-nix, which could build PRs even before merging.

Another thing, which may make iterating on ROS with Nix faster is my [ros2nix](https://github.com/wentasah/ros2nix) tool. With it, you can create Nix expressions directly from `package.xml`. I use it, for example, to test whether a development version of a ROS package (not yet present in a ROS release) fixes the problems I have. If not, I can easily create and test a fix, which works with Nix and submit it upstream.

So I'd like to invite everybody interested in ROS to cooperate in [nix-ros-overlay](https://github.com/lopsided98/nix-ros-overlay), where it should be faster than in nixpkgs. After ROS is stable and boring (if ever), we can think about merging that to nixpkgs.
