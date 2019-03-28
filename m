From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-docker module/package
Date: Thu, 28 Mar 2019 08:09:18 +0000
Message-ID: <51733.c477491608@nixpkgs.nixlore.dev>
In-Reply-To: <51733@nixpkgs.nixlore.dev>
References: <51733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51733#issuecomment-477491608
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not with me, but when I created images using tensorflowWithCuda in 18.09, I would then run `docker run` with those parameters in order to make it work. If not, TF would complain of mismatched library versions. Basically the host `libcuda.so` had to be mounted into the container. However I thought using the new nvidia runtime would mean that it would automatically figure out to do this, since I didn't see any examples of those parameters being used by NVIDIA documentation.
