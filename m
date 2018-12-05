From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockertools buildImage: support new-style image specs
Date: Wed, 05 Dec 2018 16:01:55 +0000
Message-ID: <51528.c444538635@nixpkgs.nixlore.dev>
In-Reply-To: <51528@nixpkgs.nixlore.dev>
References: <51528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51528#issuecomment-444538635
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder what sort of fundamental tooling we'd need for these scripts. Maybe we have a few functions here, hiding behind ugly bash:

 - given a directory + a bit of metadat, produce a layer
 - take a list of layers to produce an image
 - iterate over an image's layers

I took a look at umoci (https://umo.ci) and it seems interesting, though can't produce an individual layer. I'm afraid our unique approach to packages makes us require unique tooling ... I also looked at buildah https://github.com/containers/buildah but it seems to require capabilities which aren't available in a build sandbox.
