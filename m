From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Composable docker images with Nix
Date: Thu, 17 Dec 2015 19:35:40 +0000
Message-ID: <11156.c165558254@nixpkgs.nixlore.dev>
In-Reply-To: <11156@nixpkgs.nixlore.dev>
References: <11156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11156#issuecomment-165558254
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @lethalman, [it works well](https://gist.github.com/rvl/c1ca657882a883195f49#file-test-docker-nix-L67). Is there anything we can do to help getting this merged?

I reviewed the code (or tried to). The only questions I can come up with are:
- how long will the docker hub registry `/v1` continue to work?
- is there any way of calculating a timestamp for a derivation which isn't 1970?
- is the `result` let-binding needed in `buildImage`? (seems to work without it)
- is an end-to-end test possible? ... e.g. build an image, load into docker, check that it runs.
