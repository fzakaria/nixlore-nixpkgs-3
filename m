From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: Handle lvm cached volumes properly
Date: Mon, 20 Nov 2017 00:34:10 +0000
Message-ID: <15516.c345564062@nixpkgs.nixlore.dev>
In-Reply-To: <15516@nixpkgs.nixlore.dev>
References: <15516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15516#issuecomment-345564062
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently having what I believe is the same issue: adding
```
boot.initrd.kernelModules = [ "dm-thin-pool" ];
```
triggers
```
stage-1-init: /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-thin-provisioning-tools-0.6.3/bin/thin_check: execvp failed: No such file or directory
```

I guess that's due to [this `nuke-refs`](https://github.com/NixOS/nixpkgs/blob/56904d7c423f2b13b37fbd29f39bbb4b52bc7824/pkgs/build-support/kernel/modules-closure.sh#L32).

I wonder if adding `-e ${thin-provisioning-tools}` or equivalent to the `nuke-refs` call would solve the issue, though unfortunately won't have much time to test for the time being.
