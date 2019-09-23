From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unison fails t build, citing 'Unbound value Gpointer.region_of_string' (nixOs 19.03)
Date: Mon, 23 Sep 2019 06:24:59 +0000
Message-ID: <61867.c533973240@nixpkgs.nixlore.dev>
In-Reply-To: <61867@nixpkgs.nixlore.dev>
References: <61867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61867#issuecomment-533973240
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, on your commit 0c095478
```
$ nix-instantiate -A unison --argstr system x86_64-darwin
/nix/store/yrb0hyd3nb6w6n10kp055hadm6vf7snn-unison-2.51.2.drv
```
and that one only depends on ocaml 4.0.5.  I don't know how you "switched" it, but I expect this is about purity problems &ndash; and perhaps it would be worked around by using sandboxing.
