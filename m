From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add intel-compute-runtime / Intel NEO driver stack
Date: Tue, 30 Jul 2019 06:55:02 +0000
Message-ID: <63705.rc308559362@nixpkgs.nixlore.dev>
In-Reply-To: <63705@nixpkgs.nixlore.dev>
References: <63705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63705#discussion_r308559362
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencl-clang/cc-wrapper.patch b/pkgs/development/libraries/opencl-clang/cc-wrapper.patch
> @@ -0,0 +1,41 @@
> [...]
> ++# -cc1 is an undocumented clang option that causes the frontend
> ++# to be invoked directly rather than the compiler driver.
> ++# Passing options which can only be handled by the driver
> ++# e.g. -B... and -L... will cause it to fail.
> ++# Rather than trying to pass only options that will work, let's
> ++# just remove all of them. -cc1 is supposed to be for clang developers
> ++# only; we only care about it because intel-compute-runtime needs it
> ++# for OpenCL compilation.

I would keep it, but make it shorter:

> When the private flag `-cc1` is passed to clang, we need to strip other arguments like `-B` and `-L` as they cause clang to fail. It is used for example when compiling OpenCL for the intel-compute-runtime.
