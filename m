From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Composable docker images with Nix
Date: Thu, 19 Nov 2015 21:28:28 +0000
Message-ID: <11156.c158203277@nixpkgs.nixlore.dev>
In-Reply-To: <11156@nixpkgs.nixlore.dev>
References: <11156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11156#issuecomment-158203277
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trishume so it seems possible to do with `runInLinuxVM`, however there's a drawback of `docker save/load`. The name of the image cannot be chosen when loading, but it can be renamed afterwards. So indeed we can generate layered images, but well that's really a docker limitation.

Also other the limitation is that kvm is needed in order to do the merge.

Will do a complete PR.
