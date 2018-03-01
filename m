From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.pullImage SHA256 mismatch
Date: Thu, 01 Mar 2018 08:33:36 +0000
Message-ID: <36151.c369514869@nixpkgs.nixlore.dev>
In-Reply-To: <36151@nixpkgs.nixlore.dev>
References: <36151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36151#issuecomment-369514869
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adelbertc The sha you have to specify in the `dockerTools.pullImage` is not the `digestID` of the image. It is the sha of the output path (see `nix-hash`) which is a tar file of the image (generated with `docker save`).
So as suggested by @markus1189 , use `0krb538sxyq9wr12glkm9z0w3pbiplx4g5hx9h5z9h3pmi6qqq89`.
