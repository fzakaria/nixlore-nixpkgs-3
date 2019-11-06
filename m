From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Port gnome3 like tests to python and udisks2
Date: Wed, 06 Nov 2019 18:46:39 +0000
Message-ID: <72860.rc343264390@nixpkgs.nixlore.dev>
In-Reply-To: <72860.patch.eee5986ac3c7@nixpkgs.nixlore.dev>
References: <72860@nixpkgs.nixlore.dev> <72860.patch.eee5986ac3c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72860#discussion_r343264390
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installed-tests/gdk-pixbuf.nix b/nixos/tests/installed-tests/gdk-pixbuf.nix
> @@ -0,0 +1,13 @@
> [...]
> +
> +  testConfig = {
> +    # Tests allocate a lot of memory trying to exploit a CVE
> +    # but qemu-system-i386 has a 2047M memory limit
> +    virtualisation.memorySize = if pkgs.stdenv.isi686 then 2047 else 4096;
> +  };
> +
> +  testRunnerFlags = "-t 1800";

Probably better to use full option name 

```suggestion
  testRunnerFlags = "--timeout 1800";
```
