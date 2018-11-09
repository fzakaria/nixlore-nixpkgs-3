From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ceph: 12.2.7->13.2.4
Date: Fri, 09 Nov 2018 08:58:29 +0000
Message-ID: <49866.rc232180055@nixpkgs.nixlore.dev>
In-Reply-To: <49866.patch.b26df49660af@nixpkgs.nixlore.dev>
References: <49866@nixpkgs.nixlore.dev> <49866.patch.b26df49660af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49866#discussion_r232180055
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -1,12 +1,173 @@
> [...]
> +    wrapPythonProgramsIn "$out/bin" "$out $pythonPath"
> +    wrapPythonProgramsIn "$client/bin" "$client $out $pythonPath"
> +    wrapProgram $out/bin/ceph-mgr --prefix PYTHONPATH ":" "$out/lib/ceph/mgr:$out/lib/python2.7/site-packages/"
> +  '';
> +
> +  enableParallelBuilding = true;
> +
> +  outputs = [ "out" "lib" "dev" "doc" "client" "man" ];

I understand the use of a `client` output, but it's a bit unidiomatic. It might be worth leaving these things in `out` and providing a separate drv that copies these out? Not sure...
