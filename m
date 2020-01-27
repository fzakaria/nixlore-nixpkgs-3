From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/docker-containers.nix: enhance functionality
Date: Mon, 27 Jan 2020 09:31:09 +0000
Message-ID: <78366.r348514167@nixpkgs.nixlore.dev>
In-Reply-To: <78366@nixpkgs.nixlore.dev>
References: <78366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78366#pullrequestreview-348514167
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Could you enrich the test by adding a testcase for these features?

Another way to manage the image would be to use Skopeo since it is able to pull image from a registry as well as from local file. But we would have to change the interface of this module, and i'm not sure this is what we want ;)
For instance, instead of `image`, we could define these two options:
```
imageUrl = "docker://alpine"
imageName = "alpine"
```
or
```
imageUrl = "docker-archive://${dockerTools.buildImage {name...}}"
imageName = "myImage"
```

These attribute could then be used to build a Skopeo command:
```
skopeo copy ${imageUrl} docker-deamon://${imageName}
```
which loads a image to the local Docker deamon.
