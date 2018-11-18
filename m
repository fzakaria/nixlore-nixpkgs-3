From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvisor: init at 2018-11-10
Date: Sun, 18 Nov 2018 09:18:39 +0000
Message-ID: <50218.rc234434805@nixpkgs.nixlore.dev>
In-Reply-To: <50218.patch.e38bc1ca129b@nixpkgs.nixlore.dev>
References: <50218@nixpkgs.nixlore.dev> <50218.patch.e38bc1ca129b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50218#discussion_r234434805
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/gvisor/default.nix b/pkgs/applications/virtualization/gvisor/default.nix
> @@ -0,0 +1,176 @@
> [...]
> +          --replace \
> +            'urls = ["https://github.com/abseil/abseil-cpp/archive/master.zip"],' \
> +            'urls = ["https://github.com/abseil/abseil-cpp/archive/${abseilRev}.zip"], sha256 = "${abseilHash}",'
> +
> +        find "$out" -name '*.sh' -exec \
> +          sed -i 's|#!/bin/bash|#!${bash}/bin/bash|g' {} \;
> +
> +        find "$out" -name '*.go' -exec \

It seems this is only required by tests. Could you try with `'*_test.go'`?
Also, it woul be nice to patch this upstream:/
