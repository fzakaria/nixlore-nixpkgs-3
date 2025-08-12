From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: generate-config.pl does not work well with boot.kernelPatches.extraConfig
Date: Tue, 12 Aug 2025 08:12:17 +0000
Message-ID: <59914.c3178216008@nixpkgs.nixlore.dev>
In-Reply-To: <59914@nixpkgs.nixlore.dev>
References: <59914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59914#issuecomment-3178216008
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case, I tried building an old kernel and got in the log, similarly to what was already diagnosed:

```
QUESTION:     Ethernet Bridge nf_tables support, NAME: NF_TABLES_BRIDGE, ALTS: Y/n/?, ANSWER: m
```

Where:

https://github.com/NixOS/nixpkgs/blob/dd8ba8fdf543395c1066b432a4c7f0202f561672/pkgs/os-specific/linux/kernel/common-config.nix#L360-L361

And:

https://github.com/NixOS/nixpkgs/blob/dd8ba8fdf543395c1066b432a4c7f0202f561672/lib/kernel.nix#L19-L22

So I used:

```nix
structuredExtraConfig = {
  # Otherwise getting an error similar to this:
  # https://github.com/NixOS/nixpkgs/issues/59914
  NF_TABLES_BRIDGE = pkgs.lib.mkForce pkgs.lib.kernel.yes;
};
```

To fix the issue with my (old) kernel. Indeed the error message could be much more informative.
