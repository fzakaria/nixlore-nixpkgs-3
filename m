From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Simplify kernel build
Date: Wed, 17 Jan 2018 09:10:36 +0000
Message-ID: <2296.c358242061@nixpkgs.nixlore.dev>
In-Reply-To: <2296@nixpkgs.nixlore.dev>
References: <2296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2296#issuecomment-358242061
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building a kernel is still very annoying because:
- it generates first the config and then restarts the process  (unpacking/patching) for the kernel compilation. Why ? I would like to generate the config on the go instead.
- some parameters are in platforms.nix (kernelAutoModules etc) for no good reason, i.e., I have to crosscompile the kernel just to set kernelAutoModules to false.
some more rants here https://groups.google.com/forum/#!topic/nix-devel/FAjNtd3drZI 

The recent patch https://github.com/NixOS/nixpkgs/pull/33813 makes improvements easier since there is now only one codepath for corsscompilation and the native one.
I would like to provide a patch but as it is some work, I would like to find some agreement first on what is mergeable.
