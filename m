From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: Enable X86_AMD_PLATFORM_DEVICE
Date: Sun, 08 Sep 2019 17:38:17 +0000
Message-ID: <68312.r285227020@nixpkgs.nixlore.dev>
In-Reply-To: <68312@nixpkgs.nixlore.dev>
References: <68312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68312#pullrequestreview-285227020
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The option [was added in 4.0](https://cateee.net/lkddb/web-lkddb/X86_AMD_PLATFORM_DEVICE.html), so I guess it's fine without version specific conditionals, considering the range of kernels held in nixpkgs

```
~/tmp/nixpkgs/nixpkgs $ nix eval '(with import ./. {}; builtins.map (attr: pkgs."${attr}".version) (builtins.filter (lib.strings.hasPrefix "linux_") (builtins.attrNames pkgs)))'
[ "4.14.141" "4.19.69" "4.4.190" "4.9.190" "5.2.11" "4.19.69" "4.14.120-160" "4.14.120-160" "5.2.11" "5.2.11" "5.2.11" "4.19.55-mptcp_v0.95" "4.14.127-mptcp_v0.94.6" "4.19.55-mptcp_v0.95" "4.14.98-1.20190215" "5.2-rc7" "5.1.2019.08.21" "5.2-rc7" ]
```

Note for other maintainers: it would be nice to have proper guidelines stating from which kernel version condtionals should be added. Though I figure going from the lower bounds in nixpkgs is alright.

Reviewed-by: samueldr <samueldr@users.noreply.github.com>
