From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.03] nvidia-docker: failure to find libnvidia-ml.so on LD_LIBRARY_PATH
Date: Fri, 24 Apr 2020 16:59:12 +0000
Message-ID: <83713.c619131342@nixpkgs.nixlore.dev>
In-Reply-To: <83713@nixpkgs.nixlore.dev>
References: <83713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83713#issuecomment-619131342
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like nvidia-docker is still using nvidia-docker2 as opposed to the newer nvidia-container-toolkit, which may warrant upgrading the nix nvidia-docker ecosystem as the newer version seems to be simpler (doesn't involve replacing docker's runc) and nvidia-container-toolkit is cross compatible with podman (rootless docker alternative by redhat)
