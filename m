From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.tensorflow: 1.15.0 -> 2.0.0
Date: Thu, 10 Oct 2019 14:06:51 +0000
Message-ID: <70910.c540603495@nixpkgs.nixlore.dev>
In-Reply-To: <70910@nixpkgs.nixlore.dev>
References: <70910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70910#issuecomment-540603495
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please keep 1.14/1.15 around for a while! A lot of users cannot switch to TF 2.0's compat mode, they completely dropped `tf.contrib`, on which a lot of models depend (for instance, all our models use at least something from `tf.contrib`), and `tensorflow-addons` currently only provides a subset of the original functionality.

Upstream will soon release 1.15 and they will provide security updates for another year:
https://twitter.com/TensorFlow/status/1182007823120633864

Edit: just wanted to add: I would think that for most folks who are still stuck on 1.x, having `libtensorflow-bin` and `pythonPackages.libtensorflow-bin` would be good enough (which is what we have been using so far).
