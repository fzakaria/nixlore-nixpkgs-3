From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [19.03] tensorflow-tensorboard requires tensorflow python module to be importable
Date: Thu, 24 Oct 2019 03:47:13 +0000
Message-ID: <61173.c545730602@nixpkgs.nixlore.dev>
In-Reply-To: <61173@nixpkgs.nixlore.dev>
References: <61173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61173#issuecomment-545730602
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: Tensorboard-2.0 requires wheel (with only protobuf>=3.6) and will run without tensorflow. This ticket is tagged with 19.03 -- will bumping tensorboard to 2.0 close this issue?

>     $  nix-shell -I nixpkgs=$(pwd) -p 'pkgs.python2.withPackages(ps: [ps.tensorflow-tensorboard])' 
>     $ tensorboard
>     TensorFlow installation not found - running with reduced feature set.
>     Error: A logdir or db must be specified. For example `tensorboard --logdir mylogdir` or `tensorboard --db sqlite:~/.tensorboard.db`. Run `tensorboard --helpfull` for details and examples. 

Identical output with python3. Please test in https://github.com/NixOS/nixpkgs/pull/71890
   
-----------

~I'm currently investigating bumping tensorboard (which is backed-up by bumping protobuf and failing protobuf test suites for anything over 3.x, see #71889) and am not sure this is an issue for more recent versions of tensorboard.

Of note, tensorboard has a [`compat` module](https://github.com/tensorflow/tensorboard/blob/dc71eeea403eb027612422ab6cd3061d4f9a10f3/tensorboard/compat/__init__.py#L15) which is explicitly created to break circular dependencies. Tensorflow does seem to be required, however, for almost all plugins. which are bundled with tensorboard.~

I'm fairly invested in how this ticket will turn out. In truth, I'm trying to fix the test suite for pytorch-1.3.0 now that #65041 is merged. Pytorch-1.3.0 has added a tensorboard test suite which I believe requires tensorboard-2.0. Pulling in a transitive tensorflow dependency would be unfortunate overhead.
