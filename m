From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/virtualisation.podman: Init module
Date: Tue, 21 Apr 2020 09:27:51 +0000
Message-ID: <85604.c617064935@nixpkgs.nixlore.dev>
In-Reply-To: <85604@nixpkgs.nixlore.dev>
References: <85604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85604#issuecomment-617064935
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have created a new `virtualisation.containers` module. 
The `cri-o` module was also creating `/etc/containers/policy.json` so these modules would be mutually exclusive.
With this change things composes much better with multiple container runtimes.
This leads to a much smaller `podman` module with a better defined scope.
