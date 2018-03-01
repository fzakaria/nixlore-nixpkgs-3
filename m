From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.pullImage SHA256 mismatch
Date: Thu, 01 Mar 2018 09:17:42 +0000
Message-ID: <36151.c369528308@nixpkgs.nixlore.dev>
In-Reply-To: <36151@nixpkgs.nixlore.dev>
References: <36151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36151#issuecomment-369528308
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@markus1189 To pull an image, a `docker pull` is realized in a VM. Then, a `docker save` is used to produce a tar of the image. A `nix-hash` is then applied on the tar image.
You can see https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/docker/pull.sh#L35
