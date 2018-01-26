From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [discussion] patchShebangs and cross: what tools to use?
Date: Fri, 26 Jan 2018 16:27:46 +0000
Message-ID: <33956.c360832934@nixpkgs.nixlore.dev>
In-Reply-To: <33956@nixpkgs.nixlore.dev>
References: <33956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33956#issuecomment-360832934
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> Or is it to produce outputs meant for hostPlatform?
> It is that and that alone.
>A long term goal is to kind of allow different outputs to effectively live in different bootstrapping stages.

I don't get this. Again, the kernel build system does things like probing the capabilities of the cross compiler, dynamically generates header files, compiles internal helper programs like `fixdep`, etc. that are all needed for compiling external kernel modules against that kernel. The development headers and the result itself simply need to be built at the same time.
