From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mask-rcnn: init at 2.1
Date: Tue, 25 Feb 2020 10:20:10 +0000
Message-ID: <80520.c590792788@nixpkgs.nixlore.dev>
In-Reply-To: <80520@nixpkgs.nixlore.dev>
References: <80520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80520#issuecomment-590792788
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that `mask-rcnn` can be used with cuda or without cuda. This means that we should have a cuda version as well. This is similar to the other packages that have `WithCuda` as a suffix. However because the name of this is `mask-rcnn` then I guess it's more like `mask-rcnn-with-cuda` and `mask-rcnn`.

Also this should be kept as a library, not application.

Then `mask-rcnn-with-cuda` will have `tensorflow` substituted with `tensorflowWithCuda`.

The only other package that has `WithCuda` that isn't the tensorflow/theano/pytorch is `colmap` where there's `colmapWithCuda`. It could make sense that this only applies to applications, and libraries should be as the basic version.
