From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Autorecon: init at 0-unstable-2025-11-16
Date: Wed, 02 Sep 2026 10:08:05 +0000
Message-ID: <525356.rc3912989992@nixpkgs.nixlore.dev>
In-Reply-To: <525356.patch.491d2eb7a45c@nixpkgs.nixlore.dev>
References: <525356@nixpkgs.nixlore.dev> <525356.patch.491d2eb7a45c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525356#discussion_r3912989992
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260902100805.nRMatiq1c15oanb3R2v02Et2my2c9zSDexrsiWbs2B8@z>

> diff --git a/pkgs/by-name/au/autorecon/package.nix b/pkgs/by-name/au/autorecon/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    impacket
> +    platformdirs
> +    psutil
> +    requests
> +    toml
> +  ];
> +
> +  propagatedBuildInputs = [

Running it revealed yet more dependencies than the ones listed in the upstream README:

```
$ results/autorecon-x86_64-linux/bin/autorecon 127.0.0.1
[!] [dirbuster] The feroxbuster program could not be found. Make sure it is installed. (On Kali, run: sudo apt install feroxbuster)
[!] [oracle-scanner] The oscanner program could not be found. Make sure it is installed. (On Kali, run: sudo apt install oscanner)
[!] [oracle-tnscmd] The tnscmd10g program could not be found. Make sure it is installed. (On Kali, run: sudo apt install tnscmd10g)

[!] The following plugins failed checks that prevent AutoRecon from running: dirbuster, oracle-scanner, oracle-tnscmd
[!] Check above output to fix these issues, disable relevant plugins, or run AutoRecon with --ignore-plugin-checks to disable failed plugins at runtime.
```

`pkgs.feroxbuster` sure exists, so does a bunch of the other dir busting util alternatives.

Looking upstream, there seems to be a lot of undocumented deps. Among other things, it wants

- [`dig`](https://github.com/AutoRecon/AutoRecon/blob/e7e98f60bdc5fb1695159c1bbcdfdf2746d30fa6/autorecon/default-plugins/dns-zone-transfer.py)
- [`thc-hydra`](https://github.com/AutoRecon/AutoRecon/blob/e7e98f60bdc5fb1695159c1bbcdfdf2746d30fa6/autorecon/default-plugins/bruteforce-ftp.py)
- [`showmount`](https://github.com/AutoRecon/AutoRecon/blob/e7e98f60bdc5fb1695159c1bbcdfdf2746d30fa6/autorecon/default-plugins/showmount.py) (likely nfs-utils)
- [`ldapsearch`](https://github.com/AutoRecon/AutoRecon/blob/e7e98f60bdc5fb1695159c1bbcdfdf2746d30fa6/autorecon/default-plugins/ldap-search.py#L15)
- [`rpcclient`](https://github.com/AutoRecon/AutoRecon/blob/e7e98f60bdc5fb1695159c1bbcdfdf2746d30fa6/autorecon/default-plugins/rpcclient.py#L11) (samba)

There might be more.

I suppose these might be installed by default on kali and that's why they're not listed?
