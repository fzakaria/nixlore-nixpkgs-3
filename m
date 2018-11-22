From: "krav" <krav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ceph: 12.2.7->13.2.4
Date: Thu, 22 Nov 2018 10:02:41 +0000
Message-ID: <49866.rc235664669@nixpkgs.nixlore.dev>
In-Reply-To: <49866.rc232180055@nixpkgs.nixlore.dev>
References: <49866@nixpkgs.nixlore.dev> <49866.rc232180055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49866#discussion_r235664669
X-GitHub-Login: krav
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

I've made it a separate derivation, I think that turned out a lot better. Thanks for the idea!
