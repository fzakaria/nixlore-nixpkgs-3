From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xautolock: implement basic test to confirm functionality
Date: Tue, 13 Mar 2018 20:21:06 +0000
Message-ID: <36706.c372804936@nixpkgs.nixlore.dev>
In-Reply-To: <36706@nixpkgs.nixlore.dev>
References: <36706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36706#issuecomment-372804936
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just to confirm, the command you used worked perfectly fine for me:

```
→ HOME=/homeless-shelter NIX_PATH=nixpkgs=$(pwd) nix-instantiate ./nixos/release.nix -A tests.xautolock --option restrict-eval true --option build-timeout 1800 --arg supportedSystems '["x86_64-linux"]' 
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/vdgqdgb3m4c7gqgls38nn3d9ki4ldnr3-vm-test-run-xautolock.drv
```

I unfortunately lack some inside knowledge of our testing bot, but please let me know if there's anything I can do to resolve this issue.
