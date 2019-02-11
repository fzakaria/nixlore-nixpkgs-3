From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Mon, 11 Feb 2019 09:34:28 +0000
Message-ID: <45670.c462264515@nixpkgs.nixlore.dev>
In-Reply-To: <45670@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#issuecomment-462264515
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MasseGuillaume @knedlsepp Thanks. I've just rebased with master and fixed a minor issue that turned up in the process of getting up-to-date with the rest of nixpkgs. There's one more thing I'd like to get included in here before merging: That is, letting the etcd certs be signed by a different CA than k8s certs. As of now, you can sort of circumvent kubernetes rbac by using your k8s cert to auth against etcd - as pointed out by @colemickens. I did an experiment with implementing full etcd rbac, but that is waaay clunkier than just having separated certificate chains (or so I hope).
