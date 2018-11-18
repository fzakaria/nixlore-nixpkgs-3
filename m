From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvisor: init at 2018-11-10
Date: Sun, 18 Nov 2018 20:48:27 +0000
Message-ID: <50218.rc234461126@nixpkgs.nixlore.dev>
In-Reply-To: <50218.rc234434805@nixpkgs.nixlore.dev>
References: <50218@nixpkgs.nixlore.dev> <50218.rc234434805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50218#discussion_r234461126
X-GitHub-Login: andrew-d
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

I'll look into patching this upstream at some point, sure. For now, fixed this, the merge conflict, and force-pushed.
