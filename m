From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kubernetes: 1.7.9 -> 1.9.1
Date: Sun, 04 Feb 2018 20:29:47 +0000
Message-ID: <33954.c362936932@nixpkgs.nixlore.dev>
In-Reply-To: <33954@nixpkgs.nixlore.dev>
References: <33954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33954#issuecomment-362936932
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about something like [this?](https://github.com/srhb/nixpkgs/commit/bf58890a5ae74ed64983f15f61e6aa8e7ccbe515)

The issue with the current tests is that there is no longer a default ClusterRoleBinding that confers registration access for kubelets with users in the `system:nodes` group. To alleviate this, I've enabled the Node authorizer, which requires the username (CN) `be system:node:<nodename>`. I've also thrown in the NodeRestriction admission controller, which should furthermore limit the kubelets' access drastically.

We could just add them both to the tests, but I think they're sane defaults and match up well with what the k8s community is doing.
