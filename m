From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtensorflow: 1.9.0 -> 1.10.1
Date: Tue, 30 Apr 2019 17:39:42 +0000
Message-ID: <47025.c488045814@nixpkgs.nixlore.dev>
In-Reply-To: <47025@nixpkgs.nixlore.dev>
References: <47025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47025#issuecomment-488045814
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2 weeks ago I reverted the libtensorflow: 1.9.0 -> 1.10 upgrade because it breaks the tensorflow Haskell package which at the moment is the only user of libtensorflow. Lets wait with this upgrade until the Haskell package supports it.

Just wanted to add a data point: the Haskell package is the only user of `libtensorflow` *in the nixpkgs tree* ;) --- downstream users may also use this derivation. I used to use it, but it is now trailing so far behind that I am overriding `libtensorflow` in my local overlay. I think it would be worthwhile providing the latest Tensorflow and the version that is needed by the Haskell module. It would also bring `pythonPackages.tensorflow` and `libtensorflow` in sync.
