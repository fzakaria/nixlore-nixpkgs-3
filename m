From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: etcd not init etcd.pem with services.kubernetes.roles master
Date: Mon, 14 Sep 2020 10:34:41 +0000
Message-ID: <59364.c691968927@nixpkgs.nixlore.dev>
In-Reply-To: <59364@nixpkgs.nixlore.dev>
References: <59364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59364#issuecomment-691968927
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@johanot  I can confirm that it is fixed, but NixOS-based tests using k8s I've tried were flaky. It happened to me that `kube-apiserver` would get marked as failed after a couple of restarts through the `StartLimitIntervalSec/StartLimitBurst` mechanism. It would fail to start due to certificates not being present yet in the right locations (it looks like `certmgr` is provisioning them with a delay, I do not yet understand what its mechanism of work). This would happen to me in 1/4 test runs when running test from https://github.com/xtruder/kubenix/blob/master/examples/nginx-deployment/default.nix#L24
