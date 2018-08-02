From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel build of tensorflow fails
Date: Thu, 02 Aug 2018 13:31:05 +0000
Message-ID: <42809.c409926790@nixpkgs.nixlore.dev>
In-Reply-To: <42809@nixpkgs.nixlore.dev>
References: <42809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42809#issuecomment-409926790
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar @FRidh @jyp looks like [upstream breakage](https://github.com/tensorflow/tensorflow/issues/4807) due to tensorflow having used the value of `android_cpu` instead of `cpu` and bazel having changed the default value of `android_cpu`.

From what I've read, I believe you have to either downgrade bazel to 0.11, upgrade tensorflow, or manually [incorporate the `android_cpu` to `cpu` fix](https://github.com/tensorflow/tensorflow/pull/17508) into tensorflow
