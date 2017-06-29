From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pharo: 5.0 -> 6.0
Date: Thu, 29 Jun 2017 18:18:15 +0000
Message-ID: <26924.c312052178@nixpkgs.nixlore.dev>
In-Reply-To: <26924@nixpkgs.nixlore.dev>
References: <26924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26924#issuecomment-312052178
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Balletie Good question about use cases. It's important since this package only provides the VM which is not useful unless you combine it with an image. So where does the image come from, and how do you make sure the image and VM are compatible?

My premise on this branch is that you are downloading images from the internet, e.g. Pharo 5, Pharo 6, Pharo 7 preview, Moose 6, Moose 6.1, DrGeo, etc, and you often have no special knowledge of which VM is required (and don't care - you just want to run the image.) So in this case the wrapper script does the right thing by making sure all VMs are available and selecting the appropriate one.

(Could be that those images are often distributed together with "appropriate" VMs but those will be binaries that you can't simply run on NixOS out of the box.)

Note: There are many Pharo images in the wild, and each one works with only _one_ of the cog32/spur32/spur64 variants, so any time we drop a VM variant we are limiting the set of images that can be opened.
