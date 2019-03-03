From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xournalpp: init at 1.0.8
Date: Sun, 03 Mar 2019 20:28:25 +0000
Message-ID: <56748.rc261885177@nixpkgs.nixlore.dev>
In-Reply-To: <56748.rc261869088@nixpkgs.nixlore.dev>
References: <56748@nixpkgs.nixlore.dev> <56748.rc261869088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56748#discussion_r261885177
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

Actually, I answered my own question: `fetchFromGitHub` doesn't appear to keep the `.git` subdirectory, so it's useless anyway :sweat_smile: Removed!
