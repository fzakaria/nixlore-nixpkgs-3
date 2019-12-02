From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_5_0: restore __kernel_fpu_{begin,restore}
Date: Mon, 02 Dec 2019 00:06:28 +0000
Message-ID: <61076.c560178039@nixpkgs.nixlore.dev>
In-Reply-To: <61076@nixpkgs.nixlore.dev>
References: <61076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61076#issuecomment-560178039
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to `show-derivation`, my 19.09 system on 4.19.86 has been patched:
```
nix show-derivation /nix/store/hv84pqznindpcdc7szgyvh4dinq9ls6w-linux-4.19.86.drv
...
"patches": "/nix/store/mnlqwys9dxznjcvq4w3s0435s9ql8qv8-bridge-stp-helper.patch 
/nix/store/h4c3bag6lv3y47sbx83339xnalmlmdmg-modinst-arg-list-too-long.patch 
/nix/store/l24rm77fgrycjyjwx75b14wk1n4x49p9-export_kernel_fpu_functions.patch 
/nix/store/hdr6v584ig3dpjlcs9afxxky3lvzm2nw-randstruct-provide-seed.patch",
```
