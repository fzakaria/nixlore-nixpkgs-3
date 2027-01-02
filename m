From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastrpc: init at 1.0.10
Date: Sat, 02 Jan 2027 02:47:30 +0000
Message-ID: <595228.r6587627979@nixpkgs.nixlore.dev>
In-Reply-To: <595228@nixpkgs.nixlore.dev>
References: <595228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595228#pullrequestreview-6587627979
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102024730.15ebS9RWcfU4_hFIBsxqvN8Xbkifd7qcw67CMFVSX2o@z>

Changes requested.

@birkskyum hi again, I implemented the cleanest and generic nixos module for fastrpc
https://github.com/dmfrpro/glymur-hardware/blob/main/modules/fastrpc.nix

It accounts for:
1. automatic deviceTree parsing even when we don't set hardware.deviceTree.name (in the future with automatic DTB discovery)
2. Generated schema for all domains including legacy ones
3. Solved DSP libs issue - we can pass path to libs instead, keeping flexibility (for example qcom-va-driver can pass own DSP libs)

Feel free to kang byte-to-byte my code ignoring REUSE  header at all, but please keep `meta.maintainers` with both you and me in nixos module. `withHardwareTests` (in fastrpc package) is optional and can be ignored

And then I'll approve and we continue with requesting approvals from guys with write-access
