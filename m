From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nftables service cannot be restarted due to checkscript
Date: Sat, 25 Mar 2017 14:47:32 +0000
Message-ID: <24318.c289216273@nixpkgs.nixlore.dev>
In-Reply-To: <24318@nixpkgs.nixlore.dev>
References: <24318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24318#issuecomment-289216273
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I have found the culpit that loads the `ip_tables` module again.

It's **Docker**. 

Apparently when Docker is started it loads the `ip_tables` and then sets up NAT:ing using it.

Since [Docker does not have nftables support](https://github.com/docker/docker/issues/26824) your only option to use both nftables and Docker is to start Docker without iptables and setup NAT:ing manually in nftables.

I had this set in my `configuration.nix` before:

```
    virtualisation.docker = {
      enable        = true;
      storageDriver = "overlay";
    };
```

To disable iptables I changed it to this:

```diff
     virtualisation.docker = {
       enable        = true;
       storageDriver = "overlay";
+      extraOptions  = "--iptables=False";
     };
```

After rebuilding and rebooting the problem I was having was gone:

```
$ lsmod | grep _tables
nf_tables_ipv4         16384  4
nf_tables              69632  11 nft_ct,nft_set_hash,nf_tables_ipv4,nft_meta,nft_set_rbtree
nfnetlink              16384  1 nf_tables
```
