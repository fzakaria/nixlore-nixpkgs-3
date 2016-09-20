From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ion3: groff -> mandoc & fix build
Date: Tue, 20 Sep 2016 10:46:20 +0000
Message-ID: <18746.c248266817@nixpkgs.nixlore.dev>
In-Reply-To: <18746@nixpkgs.nixlore.dev>
References: <18746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18746#issuecomment-248266817
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm It's true that it's not a lot considering most of this stuff is in the base system already. But consider the recompilations and the travis\hydra pulls... Btw, this is the actual numbers from my mandoc PR (https://github.com/NixOS/nixpkgs/pull/18619):

```
23M /nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24
104K    /nix/store/b5mwbrx8cldkchiqgwgkaagw91xfjr89-zlib-1.2.8
1.2M    /nix/store/r6ihzh49yjhl10ignd3qgr6ags0p5w61-mandoc-1.13.4
24M total
```

```
23M /nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24
172K    /nix/store/scblgh0h3sh65s0rp0nv79rr82mjd6cm-attr-2.4.47
200K    /nix/store/6h29qi09p6p4kh04n3pyg7wa0sn7gryv-acl-2.2.52
4.7M    /nix/store/ly5dbisg2h0k3xnfdbk955m3pc4knvjk-gcc-5.4.0-lib
848K    /nix/store/n62975gpkckivvxvlhg9hjfknspxnkkm-gnused-4.2.2
832K    /nix/store/nyj6xd7s1n1w8c0xdwk5ddhi7bjcyi9x-bash-4.3-p46
11M /nix/store/zhhb02yrp03xzfrpk06ixb0gmwrjmjff-coreutils-8.25
49M /nix/store/xcp6lrq3ynj75cqcyy7b32jgizf9jr4b-perl-5.22.2
8.6M    /nix/store/wrbnvl7f54g3dg6846c5fkx96br7z75a-groff-1.22.3
96M total
```

```
23M /nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24
172K    /nix/store/scblgh0h3sh65s0rp0nv79rr82mjd6cm-attr-2.4.47
200K    /nix/store/6h29qi09p6p4kh04n3pyg7wa0sn7gryv-acl-2.2.52
4.7M    /nix/store/ly5dbisg2h0k3xnfdbk955m3pc4knvjk-gcc-5.4.0-lib
848K    /nix/store/n62975gpkckivvxvlhg9hjfknspxnkkm-gnused-4.2.2
832K    /nix/store/nyj6xd7s1n1w8c0xdwk5ddhi7bjcyi9x-bash-4.3-p46
11M /nix/store/zhhb02yrp03xzfrpk06ixb0gmwrjmjff-coreutils-8.25
49M /nix/store/xcp6lrq3ynj75cqcyy7b32jgizf9jr4b-perl-5.22.2
8.6M    /nix/store/72fi79z1bzx3dsi20b9yk9ji547rn4kz-groff-1.22.3
108K    /nix/store/glbqi0b5j96gs4mfkq2qsdmgamvifx5q-libpipeline-1.4.1
4.4M    /nix/store/xgaq1c135r0ibhl64s3bjjm4vcg0nmka-db-5.3.28
2.0M    /nix/store/gj8qyzznvz1clh6nz7054c5k37w0b16y-man-db-2.7.5
103M    total
```

Regarding the actual efforts involved, if it gets too troublesome I'll drop it. In the meantime, having a lighter dedicated man compiler isn't too bad a thing to have :) Especially when updating it doesn't mean recompiling systemd...
