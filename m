From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes: 1.15.4 -> 1.16.3
Date: Thu, 10 Oct 2019 11:40:13 +0000
Message-ID: <70905.c540531244@nixpkgs.nixlore.dev>
In-Reply-To: <70905@nixpkgs.nixlore.dev>
References: <70905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70905#issuecomment-540531244
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@saschagrunert Thank you! 

Looks like this breaks something in the CNI components:

```
machine2# [  406.457500] kubelet[1126]: W1010 11:36:36.841528    1126 cni.go:202] Error validating CNI config &{mynet  false [0xc000fb2740] [123 34 99 110 105 86 101 114 115 105 111 110 34 58 34 34 44 34 110 97 109 101 34 58 34 109 121 110 101 116 34 44 34 112 108 117 103 105 110 115 34 58 91 123 34 100 101 108 101 103 97 116 101 34 58 123 34 98 114 105 100 103 101 34 58 34 100 111 99 107 101 114 48 34 44 34 105 115 68 101 102 97 117 108 116 71 97 116 101 119 97 121 34 58 116 114 117 101 125 44 34 110 97 109 101 34 58 34 109 121 110 101 116 34 44 34 116 121 112 101 34 58 34 102 108 97 110 110 101 108 34 125 93 125]}: [plugin flannel does not support config version ""]
```

Maybe it's just related to the empty version string, but at least we know that this is not a drop-in PR.

You can run the tests yourself with `nix-build nixos/tests/kubernetes -A dns -A rbac` in order to debug the problem further. :smile:
