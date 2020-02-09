From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install hardware.parallels.package
Date: Sun, 09 Feb 2020 11:27:01 +0000
Message-ID: <79280.c583834067@nixpkgs.nixlore.dev>
In-Reply-To: <79280@nixpkgs.nixlore.dev>
References: <79280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79280#issuecomment-583834067
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depending on kernel version, the value of `hardware.parallels.package` is not a package, but `null`.

```
    # Disable for kernels 4.15 and above due to compatibility issues
    prl-tools = if stdenv.lib.versionOlder kernel.version "4.15" then callPackage ../os-specific/linux/prl-tools { } else null;
```
The module is thus broken for kernel versions at or above 4.15.
