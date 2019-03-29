From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-docker module/package
Date: Fri, 29 Mar 2019 07:22:38 +0000
Message-ID: <51733.c477895889@nixpkgs.nixlore.dev>
In-Reply-To: <51733@nixpkgs.nixlore.dev>
References: <51733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51733#issuecomment-477895889
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just thinking about this... this might be a nix specific issue, as the image that I'm trying to run used `dockerTools.buildImage` function which packages the `libcuda.so` into the container. Perhaps the nvidia runtime should be mounting the host's `libcuda.so` and writing the correct `LD_LIBRARY_PATH` to avoid this problem?
