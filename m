From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium is not adequately sandboxed on Linux 3.4
Date: Sun, 01 Sep 2013 11:23:08 +0000
Message-ID: <895.c23623082@nixpkgs.nixlore.dev>
In-Reply-To: <895@nixpkgs.nixlore.dev>
References: <895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/895#issuecomment-23623082
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need 3.8 or newer kernel as you can see, you need user namespaces
support.
On Sep 1, 2013 1:20 PM, "Ivan Kozik" notifications@github.com wrote:

> When I start chromium, I see this warning:
> 
> [57340:57340:0901/111157:ERROR:zygote_host_impl_linux.cc(174)] User
> namespace sandbox failed to start, running without sandbox! You need at
> least kernel 3.8.0 with CONFIG_USER_NS enabled in order to use the sandbox
> without setuid bit.
> 
> chrome://sandbox reports:
> 
> Sandbox Status
> SUID Sandbox: No
> PID namespaces: No
> Network namespaces: No
> Seccomp-BPF sandbox: No
> 
> You are not adequately sandboxed!
> 
> I have tried kernels
> 
> Linux nixos 3.4.56 #1-NixOS SMP Sun Aug 11 10:26:47 UTC 2013 x86_64 GNU/Linux
> 
> and
> 
> Linux nixos 3.4.59 #1-NixOS SMP Sun Sep 1 07:45:17 UTC 2013 x86_64 GNU/Linux
> 
> cc @aszlig https://github.com/aszlig
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/895
> .
