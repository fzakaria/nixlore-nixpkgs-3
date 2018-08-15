From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] global-platform-pro: init at 0.3.10-rc11
Date: Wed, 15 Aug 2018 09:32:40 +0000
Message-ID: <44288.rc210216955@nixpkgs.nixlore.dev>
In-Reply-To: <44288.patch.6195eee47a11@nixpkgs.nixlore.dev>
References: <44288@nixpkgs.nixlore.dev> <44288.patch.6195eee47a11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44288#discussion_r210216955
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/global-platform-pro/default.nix b/pkgs/development/tools/global-platform-pro/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +        nativeBuildInputs = [ jdk maven ];
> +        buildPhase = ''
> +            while mvn package -Dmaven.repo.local=$out/.m2 -Dmaven.wagon.rto=5000; [ $? = 1 ]; do
> +                echo "timeout, restart maven to continue downloading"
> +            done
> +        '';
> +        # keep only *.{pom,jar,sha1,nbm} and delete all ephemeral files with lastModified timestamps inside
> +        installPhase = ''find $out/.m2 -type f -regex '.+\(\.lastUpdated\|resolver-status\.properties\|_remote\.repositories\)' -delete'';

(damn that is an ugly regex syntax)

Please quote the shell variable and maybe put the command into its own line:

```
installPhase = ''
# command
''
```

Where is this actually installing anything?
