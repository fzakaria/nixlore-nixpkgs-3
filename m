From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cheesecutter: init at unstable-2019-12-06
Date: Thu, 19 Mar 2020 19:45:20 +0000
Message-ID: <82666.rc395278037@nixpkgs.nixlore.dev>
In-Reply-To: <82666.patch.baf747b2340d@nixpkgs.nixlore.dev>
References: <82666@nixpkgs.nixlore.dev> <82666.patch.baf747b2340d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82666#discussion_r395278037
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cheesecutter/default.nix b/pkgs/applications/audio/cheesecutter/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +    wrapProgram $out/bin/ccutter \
> +      --set LD_LIBRARY_PATH "${lib.makeLibraryPath buildInputs}"
> +
> +    mkdir -p $out/share/cheesecutter/example_tunes
> +    cp -r tunes/* $out/share/cheesecutter/example_tunes
> +  '';
> +

```suggestion

  postFixup = ''
    rpath=$(patchelf --print-rpath $out/bin/ccutter)
    patchelf --set-rpath "$rpath:${SDL}/lib" $out/bin/ccutter
  '';
```
```
