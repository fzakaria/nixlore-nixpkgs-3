From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: populate the nix database of the container nix store
Date: Fri, 25 Aug 2017 20:39:25 +0000
Message-ID: <28561.c325029109@nixpkgs.nixlore.dev>
In-Reply-To: <28561@nixpkgs.nixlore.dev>
References: <28561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28561#issuecomment-325029109
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@puffnfresh I think it's not trivial to add a layer, and I'm not sure it's a good idea to have a layer with a nix database without the store associated to that database.
Since the current patch doesn't change the actual behavior, but allow us to use nix inside the container, could we discuss your proposition in another PR?

Note also, we currently publish on the docker hub a docker image (`nixos/nix`) built with a dockerfile based on alpine. With this patch, we are going to generate this image with our tools :)
