From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: Added missing dependency, awk, to kube-addon-manager path
Date: Wed, 18 Jul 2018 09:14:23 +0000
Message-ID: <43725.c405865946@nixpkgs.nixlore.dev>
In-Reply-To: <43725@nixpkgs.nixlore.dev>
References: <43725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43725#issuecomment-405865946
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srhb No. The addon manager uses awk for determining whether the controller manager on the current node is leader. https://github.com/kubernetes/kubernetes/blob/master/cluster/addons/addon-manager/kube-addons.sh#L158

Thus, this only applies to muti-master setups. 

And if you look at lines 159-164, the addonmanager will ignore that leader determination failed and apply addons anyway.

We would need 1) a multi-master test suite, 2) a way of detecting that addons are applied on non-leaders.
.. but we are not there now/yet.
