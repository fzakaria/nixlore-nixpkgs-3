From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: hardware.nvidia.package option for selecting nvidia package
Date: Sun, 30 Dec 2018 12:44:52 +0000
Message-ID: <49703.c450558381@nixpkgs.nixlore.dev>
In-Reply-To: <49703@nixpkgs.nixlore.dev>
References: <49703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49703#issuecomment-450558381
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module will now check for driver names with versions. It's ugly but it functions.

Regarding `bumblebee`, I am not sure how to solve that. In that case, one would ideally also be able to point to a specific `nvidia` package. Clearly, I don't want to duplicate this logic in that module. I suppose the `nvidia` module could be extended to operate differently in case `bumblebee` is activated. E.g., all the options are offered, but actually loading the kernel module would depend on whether `bumblebee` is activated. I'll keep it out of this PR.
