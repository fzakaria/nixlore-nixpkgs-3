From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xournalpp: init at 1.0.8
Date: Sun, 03 Mar 2019 20:26:20 +0000
Message-ID: <56748.rc261885081@nixpkgs.nixlore.dev>
In-Reply-To: <56748.rc261869088@nixpkgs.nixlore.dev>
References: <56748@nixpkgs.nixlore.dev> <56748.rc261869088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56748#discussion_r261885081
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/xournalpp/default.nix b/pkgs/applications/editors/xournalpp/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  dontFixCmake = true;
> +  preConfigure = ''
> +    fixCmakeFiles .
> +    sed -e 's|var/empty/local/bin/xopp-recording.sh|usr/local/bin/xopp-recording.sh|g' CMakeLists.txt > CMakeLists.txt.tmp
> +    mv CMakeLists.txt.tmp CMakeLists.txt
> +  '';
> +
> +  nativeBuildInputs = [ cmake gettext git makeWrapper pkgconfig ];

Do you think it's worth keeping? It does print a warning about not being able to find it, but yeah, it builds successfully without it.  Looks like it's primarily used to set a bunch of version information ([1](https://github.com/xournalpp/xournalpp/blob/master/CMakeLists.txt#L20), [2](https://github.com/xournalpp/xournalpp/blob/master/cmake/include/GitRepo.cmake), [3](https://github.com/xournalpp/xournalpp/blob/master/cmake/include/Version.cmake)), which I think is all reproducible, at least.
