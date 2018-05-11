From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ROS packaging
Date: Fri, 11 May 2018 14:51:09 +0000
Message-ID: <11713.c388387065@nixpkgs.nixlore.dev>
In-Reply-To: <11713@nixpkgs.nixlore.dev>
References: <11713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11713#issuecomment-388387065
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nuclearsandwich Some languages have tooling in nixpkgs that builds a directory full of symlinks, but a typical Nix thing is to say you want to try out a couple programs without installing them. In that case, you could say, `nix-shell -p ruby imagemagick` and you'd have a shell where the binaries associated with those packages are on `PATH`. That's the approach that doesn't scale to rosdistro variants too far beyond `ros_comm`. ROS somewhat exacerbates the potential problems with the environment variable strategy because you have `PATH`, `ROS_PACKAGE_PATH`, and `PYTHONPATH` off the top of my head.

I don't think this is a fatal issue in general, just an observation I wanted to share because it's not often you have things like `exec` fail due to environment size! 😛
