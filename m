From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-docker module/package
Date: Fri, 29 Mar 2019 10:01:45 +0000
Message-ID: <51733.c477940139@nixpkgs.nixlore.dev>
In-Reply-To: <51733@nixpkgs.nixlore.dev>
References: <51733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51733#issuecomment-477940139
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes it is definitely the older version baked into the image. That's how `dockerTools.buildImage` works it packages up the nix closure into the container. However you seem you be saying that the nvidia runtime would somehow mount the right `libcuda.so`. Then perhaps if I know where it is mounted in the local container (or how to access it), I wouldn't need to separately mount the correct `libcuda.so` from the host.
