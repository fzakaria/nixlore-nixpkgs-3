From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-docker module/package
Date: Fri, 22 Feb 2019 13:02:02 +0000
Message-ID: <51733.c466389101@nixpkgs.nixlore.dev>
In-Reply-To: <51733@nixpkgs.nixlore.dev>
References: <51733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51733#issuecomment-466389101
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, basically this packages a simple wrapper around docker, `nvidia-docker` that adds `--runtime=nvidia` to the docker command, so the two are basically equivalent:
`nvidia-docker run nvidia/cuda:10.0-runtime nvidia-smi`
will pull and run that image, then run the mounted nvidia-smi bin.
Alternatively this line is taken directly from the tensorflow docker install page:
`docker run --runtime=nvidia -it --rm tensorflow/tensorflow:latest-gpu python -c "import tensorflow as tf; tf.enable_eager_execution(); print(tf.reduce_sum(tf.random_normal([1000, 1000])))"`
It should print something about your GPU when run.
You can also pull and run tensorflow/tensorflow:latest-gpu-jupyter and play around with that for experimentation.
