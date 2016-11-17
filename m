From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boot failing since update to linux-4.8 with grsecurity
Date: Thu, 17 Nov 2016 08:44:37 +0000
Message-ID: <20490.c261188223@nixpkgs.nixlore.dev>
In-Reply-To: <20490@nixpkgs.nixlore.dev>
References: <20490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20490#issuecomment-261188223
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the (failing) kernel is 4.8.8 with grsecurity. I fix set some options in my `configuration.nix`:

```
        nixpkgs.config = {
...
                packageOverrides = pkgs: rec {
                        linuxPackages = pkgs.linuxPackages_latest;      # To get latest kernel.
...
                        stdenv = pkgs.stdenv // {
                                platform = pkgs.stdenv.platform // {
                                        kernelExtraConfig =
                                    ''
                                    #CONFIG_CFG80211_INTERNAL_REGDB
                                    EXPERT y
                                    CFG80211_CERTIFICATION_ONUS y
                                    ATH10K_DFS_CERTIFIED y
                                    NET_SCH_HTB y
                                    NET_SCH_CBQ y
                                    NET_SCH_PRIO y
                                    NET_SCH_MULTIQ y
                                    NET_SCH_TBF y
                                    NET_SCH_QFQ y
                                    NET_SCH_CODEL y
                                    NET_SCH_FQ_CODEL y
                                    NET_SCH_FQ y
                                    NET_SCH_INGRESS y
                                    NET_CLS_FW y
                                    NET_CLS_U32 y
                                    NET_CLS_BASIC y
                                    NET_CLS_TCINDEX y
                                    NET_EMATCH y
                                    NET_EMATCH_CMP y
                                    NET_EMATCH_NBYTE y
                                    NET_EMATCH_U32 y
                                    NET_ACT_MIRRED y
                                    '';
                                };
                        };
```

I have just one drive in this system with one partition (plus an optical drive, probably not relevant):

```
# lsblk
NAME   MAJ:MIN RM  SIZE RO TYPE MOUNTPOINT
sda      8:0    0 29.8G  0 disk 
└─sda1   8:1    0 29.8G  0 part /
sr0     11:0    1 1024M  0 rom 
```
