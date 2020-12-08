From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel build is not sandboxed
Date: Tue, 08 Dec 2020 09:51:49 +0000
Message-ID: <60416.c740512960@nixpkgs.nixlore.dev>
In-Reply-To: <60416@nixpkgs.nixlore.dev>
References: <60416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60416#issuecomment-740512960
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this still happening on recent `nixpkgs` ? (there were some major changes to `pkgs/build-support/kernel/modules-closure.sh` in the meantime)

Also I assume that these modules (and their options) were referenced on the kernel command line (i.e. `/proc/cmdline`) in your case? `modprobe` parses that, so that's probably the source of the impurity.
