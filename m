From: "trishume" <trishume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Composable docker images with Nix
Date: Fri, 20 Nov 2015 21:32:14 +0000
Message-ID: <11156.c158530301@nixpkgs.nixlore.dev>
In-Reply-To: <11156@nixpkgs.nixlore.dev>
References: <11156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11156#issuecomment-158530301
X-GitHub-Login: trishume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Holy crap, composable docker builds reimplemented with Nix in <100 lines of Nix expressions. They look really easy to use. This is really cool work @lethalman!

I wonder how well hydra could do as a container build infrastructure. I worked at a company that was scaling up a containerized deployment process and their container build system was built from scratch. It later became a bottleneck since it wasn't distributed. Using Hydra's distributed builds could have solved that problem and they wouldn't have even had to write the build infrastructure that they did.

Might even be able to plug a deployment framework up to Hydra to ship the built containers to a cluster.
