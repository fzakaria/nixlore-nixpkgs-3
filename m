From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coccinelle: 1.0.0-r23 -> 1.0.6
Date: Sat, 04 Mar 2017 06:49:55 +0000
Message-ID: <23460.c284132708@nixpkgs.nixlore.dev>
In-Reply-To: <23460@nixpkgs.nixlore.dev>
References: <23460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23460#issuecomment-284132708
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests fail on darwin:

> Testing if spatch works with python scripts...
> Python error: dlopen(/nix/store/jjvnm28scpgrbm9pklmrk5373k9g2scf-python-2.7.13/lib/python2.7/lib-dynload/operator.so, 2): Symbol not found: __PyUnicodeUCS4_AsDefaultEncodedString
>  Referenced from: /nix/store/jjvnm28scpgrbm9pklmrk5373k9g2scf-python-2.7.13/lib/python2.7/lib-dynload/operator.so
>  Expected in: flat namespace
> in /nix/store/jjvnm28scpgrbm9pklmrk5373k9g2scf-python-2.7.13/lib/python2.7/lib-dynload/operator.so

Maybe it’s OK to just disable tests on darwin.

Also, restricting OCaml to version 4.01 seems no longer needed (you can drop the corresponding line in `all-packages.nix`).
