From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlitebrowser: 3.10.0 -> 3.10.1 and make it work with Qt 5.9
Date: Thu, 02 Nov 2017 09:40:53 +0000
Message-ID: <31120.rc148480958@nixpkgs.nixlore.dev>
In-Reply-To: <31120.patch.dd18e063ef68@nixpkgs.nixlore.dev>
References: <31120@nixpkgs.nixlore.dev> <31120.patch.dd18e063ef68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31120#discussion_r148480958
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/sqlitebrowser/default.nix b/pkgs/development/tools/database/sqlitebrowser/default.nix
> @@ -1,32 +1,45 @@
> [...]
>    cmakeFlags = [ "-DUSE_QT5=TRUE" ];
>  
>    # A regression was introduced in CMakeLists.txt on v3.9.x
>    # See https://github.com/sqlitebrowser/sqlitebrowser/issues/832 and issues/755
>    postPatch = ''
> -    substituteInPlace CMakeLists.txt --replace 'project("DB Browser for SQLite")' 'project(sqlitebrowser)'
> +    substituteInPlace CMakeLists.txt \
> +      --replace 'project("DB Browser for SQLite")' 'project(sqlitebrowser)' \

That substitution is not needed anymore: CMakeLists.txt was fixed upstream for 3.10.x
You can also remove the 2 lines of comments above regarding this past issue.
