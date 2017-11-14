From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: Use localkube
Date: Tue, 14 Nov 2017 01:29:31 +0000
Message-ID: <31621.rc150715382@nixpkgs.nixlore.dev>
In-Reply-To: <31621.rc150688955@nixpkgs.nixlore.dev>
References: <31621@nixpkgs.nixlore.dev> <31621.rc150688955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31621#discussion_r150715382
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/minikube/localkube.patch b/pkgs/applications/networking/cluster/minikube/localkube.patch
> @@ -0,0 +1,20 @@
> [...]
> + 
> + 	//add url/file/bundled localkube to file list
> +-	lCacher := localkubeCacher{config}
> +-	localkubeFile, err = lCacher.fetchLocalkubeFromURI()
> +-	if err != nil {
> +-		return errors.Wrap(err, "Error updating localkube from uri")
> +-	}
> ++	localkubeFile = assets.NewBinDataAsset("out/localkube", "/usr/local/bin", "localkube", "0777")

The old behaviour (we made use) of was that minikube came with a local version of `localkube`.
In 0.23.0 this was changed so that minikube itself is much thinner and auto-downloads `localkube`. This patch reverts to using the local locations again.
Technically, this command looks in three locations and requires one of them to exist. `out/localkube` is what will kick in for us. But I kept the other two locations to stay with the original code.
