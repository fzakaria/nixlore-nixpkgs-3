From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: improvements
Date: Tue, 12 Jun 2018 13:17:28 +0000
Message-ID: <41884.c396585569@nixpkgs.nixlore.dev>
In-Reply-To: <41884@nixpkgs.nixlore.dev>
References: <41884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41884#issuecomment-396585569
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@steveeJ Regarding the CNI changes: The usecase at my dayjob is that we run kube-router, which (currently) requires write-access to the CNI-config as it uses the standard host-local CNI plugin and updates CIDR assignments etc. directly in the CNI-config file. For this reason, I want my CNI config to live in /run and not be a derivation.

To make it a bit more general. The number of available CNI plugins goes up over time, and I don't think CNI should be limited in such way that it can only be controlled via the k8s module. I think CNI and k8s are two seperate things - like k8s and docker. So in the future I think we should work towards decoupling kubernetes <-> CNI <-> container-runtime (docker). Many different modules might want access to the same CNI-config and binaries, so I think it should be a free choice how to manage those.

I don't like the current handling of the CNI-bin either. In my opinion, the config option should just be a path. A user could then choose whether the bin target should be a derivation or something else.
