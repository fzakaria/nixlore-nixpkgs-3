From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-udev-rules: use proper path for udev/rules.d
Date: Wed, 15 Nov 2017 16:30:57 +0000
Message-ID: <31705.c344648746@nixpkgs.nixlore.dev>
In-Reply-To: <31705@nixpkgs.nixlore.dev>
References: <31705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31705#issuecomment-344648746
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both directories are equivalent: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/hardware/udev.nix#L51

The rule file is also loaded without this patch:
```
$ realpath /etc/udev/rules.d/51-android.rules
/nix/store/y6i6avdxlzqv1d5ajb4a3911ci282ld4-udev-rules/51-android.rules
```
