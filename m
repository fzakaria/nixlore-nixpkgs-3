From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: Flexible target matching for darwin
Date: Fri, 27 Apr 2018 17:11:18 +0000
Message-ID: <36378.c385034818@nixpkgs.nixlore.dev>
In-Reply-To: <36378@nixpkgs.nixlore.dev>
References: <36378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36378#issuecomment-385034818
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like that commit broke the build for ldc on Darwin because gdb is used in some tests and doesn't work without a signed binary. https://hydra.nixos.org/build/72723666/nixlog/5

> 797: Unable to find Mach task port for process-id 85602: (os/kern) failure (0x5).
> 797:  (please check gdb is codesigned - see taskgated(8))
> 797: thread.c:93: internal-error: struct thread_info *inferior_thread(): Assertion `tp' failed.
> 797: A problem internal to GDB has been detected,
> 797: further debugging may prove unreliable.
> 

I guess this should be fixed as soon as https://github.com/NixOS/nixpkgs/pull/38624 is merged.
