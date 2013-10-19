From: "zefhemel" <zefhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker support
Date: Sat, 19 Oct 2013 13:42:07 +0000
Message-ID: <1088.c26649915@nixpkgs.nixlore.dev>
In-Reply-To: <1088@nixpkgs.nixlore.dev>
References: <1088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1088#issuecomment-26649915
X-GitHub-Login: zefhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrading the kernel is not an issue, you can configure that in your `configuration.nix`, the tricky part would be AuFS support, although that may no longer be required in future Docker versions (and be replaced by some copy-on-write LVM thing -- does that make any sense?), and perhaps LXC, although I think that's already in nixpkgs.

As for what I mean with support, I mean I'd like a Docker module to start the Docker daemon (`services.docker.enable = true;`) and a package to install the docker command line tool. In addition it would be nice to declaratively specify which docker applications to run, but that can be added later. Installing Nix inside of a docker container is a whole different issue and already possible (as I demonstrate in the Docker image you're pointing too).
