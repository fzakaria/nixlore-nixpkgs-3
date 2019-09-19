From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meta issue about kernel configuration
Date: Thu, 19 Sep 2019 06:04:22 +0000
Message-ID: <69014.c532980745@nixpkgs.nixlore.dev>
In-Reply-To: <69014@nixpkgs.nixlore.dev>
References: <69014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69014#issuecomment-532980745
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of my propositions is to tie the kernel requirement to the package (via `meta.requiredKernelConfiguration` for instance). Several packages can't be run without the proper kernel features (openvswitch/bpf/perf/mininet/powertop...).

Regarding your comment, if you just install this specific module and it doesn't declare its (required) dependency on BPF then you are screwed (in the absence of the other module) so you better declare it :p
