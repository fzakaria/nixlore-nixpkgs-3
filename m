From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: Use localkube
Date: Tue, 14 Nov 2017 01:47:53 +0000
Message-ID: <31621.rc150717709@nixpkgs.nixlore.dev>
In-Reply-To: <31621.rc150688955@nixpkgs.nixlore.dev>
References: <31621@nixpkgs.nixlore.dev> <31621.rc150688955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31621#discussion_r150717709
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

Ah I just reacted negatively to the /usr/local/bin 😄 I'd probably take that out. Feels really weird to be intentionally patching in an impure location (even if unused), especially to someone who doesn't know intimately how the code works (and who runs on a platform without a working sandbox) 😄 feels like someone adjusting the expression in future might accidentally fall through to impure behavior.
