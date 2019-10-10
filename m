From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.tensorflow: 1.15.0 -> 2.0.0
Date: Thu, 10 Oct 2019 16:58:42 +0000
Message-ID: <70910.c540678648@nixpkgs.nixlore.dev>
In-Reply-To: <70910@nixpkgs.nixlore.dev>
References: <70910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70910#issuecomment-540678648
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > A lot of users cannot switch to TF 2.0's compat mode.
> 
> Why is that? If I understand the release notes correctly (I haven't tested this yet) you should be able to just set the environment variable `TF2_BEVHAVIOR=0` and have it act like tf1.

As I mentioned, TF 2.0 with compat does not have `tf.contrib`. First sentence from the TF2 migration pages:

> It is still possible to run 1.X code, unmodified (except for contrib), in TensorFlow 2.0:

https://www.tensorflow.org/guide/migrate

We are currently migrating code to Tensorflow 2.0, but it will take a while before all the contrib functionality is rewritten.

> Keeping multiple versions with python is not simple, since the python interpreter will not be able to deal with different versions.

I am not sure if I understand. If we had a 1.14 bin version besides 2.0 bin/Bazel versions, that would be fine as long as people do not use both packages at the same time, right?

> Also there would need to be duplicates for all reverse deps etc.

Don't 1.14/2.0 largely share the same dependencies?
