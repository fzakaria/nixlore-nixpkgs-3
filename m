From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: Use localkube
Date: Tue, 14 Nov 2017 02:09:31 +0000
Message-ID: <31621.rc150720546@nixpkgs.nixlore.dev>
In-Reply-To: <31621.rc150688955@nixpkgs.nixlore.dev>
References: <31621@nixpkgs.nixlore.dev> <31621.rc150688955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31621#discussion_r150720546
X-GitHub-Login: copumpkin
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

Thanks! Otherwise it looks great, and thanks for fixing it!
