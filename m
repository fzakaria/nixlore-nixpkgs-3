From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools: custom pre- and post-procesing for docker images
Date: Mon, 23 Oct 2017 20:41:07 +0000
Message-ID: <30725.c338789906@nixpkgs.nixlore.dev>
In-Reply-To: <30725@nixpkgs.nixlore.dev>
References: <30725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30725#issuecomment-338789906
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or even
```
/nix/store/$image/manifest.json
/nix/store/$image/layer1 -> /nix/store/$layer1
/nix/store/$image/layer2 -> /nix/store/$layer2
/nix/store/$image/layer3 -> /nix/store/$layer3
```
Then loading image would be like
```
docker load < $(tar -ch /nix/store/$image)
```
And if we set default `postProcess` to `tar -ch $image` we will even have backward compatible API.
