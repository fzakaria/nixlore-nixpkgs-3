From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update path in udev rule of mdadm
Date: Thu, 29 Jan 2015 09:39:54 +0000
Message-ID: <6006.c71995323@nixpkgs.nixlore.dev>
In-Reply-To: <6006@nixpkgs.nixlore.dev>
References: <6006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6006#issuecomment-71995323
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ grep sbin /nix/store/2a1xnmzw1l1clm39r0ql2id02vvnjyp3-mdadm-3.3/lib/udev/rules.d/*
/nix/store/2a1xnmzw1l1clm39r0ql2id02vvnjyp3-mdadm-3.3/lib/udev/rules.d/63-md-raid-arrays.rules:IMPORT{program}="/sbin/mdadm --detail --export $devnode"
/nix/store/2a1xnmzw1l1clm39r0ql2id02vvnjyp3-mdadm-3.3/lib/udev/rules.d/64-md-raid-assembly.rules:ACTION=="add", RUN+="/sbin/mdadm --incremental $devnode --offroot"
/nix/store/2a1xnmzw1l1clm39r0ql2id02vvnjyp3-mdadm-3.3/lib/udev/rules.d/64-md-raid-assembly.rules:ACTION=="remove", ENV{ID_PATH}=="?*", RUN+="/sbin/mdadm -If $name --path $env{ID_PATH}"
/nix/store/2a1xnmzw1l1clm39r0ql2id02vvnjyp3-mdadm-3.3/lib/udev/rules.d/64-md-raid-assembly.rules:ACTION=="remove", ENV{ID_PATH}!="?*", RUN+="/sbin/mdadm -If $name"
```
