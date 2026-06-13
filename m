From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxcnc: module init
Date: Sat, 13 Jun 2026 22:05:16 +0000
Message-ID: <513364.rc3408672919@nixpkgs.nixlore.dev>
In-Reply-To: <513364.patch.ed6ebdb1540f@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev> <513364.patch.ed6ebdb1540f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364#discussion_r3408672919
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260613220516.Roc47W0uMaSBnxFCyy3w4SyNouWCffuyP9UI27LhfVk@z>

> diff --git a/pkgs/by-name/li/linuxcnc/package.nix b/pkgs/by-name/li/linuxcnc/package.nix
> @@ -0,0 +1,414 @@
> [...]
> +    ''
> +    # rename the setuid-apps
> +    + lib.strings.optionalString enableSetuidWrapperRedirection ''
> +      pushd -- "$out/bin/"
> +      for EXECUTABLE in ${escapeShellArgs finalAttrs.setuidApps}
> +      do
> +        mv -- "$EXECUTABLE" "$EXECUTABLE-nosetuid"
> +        ln --symbolic -- "/run/wrappers/bin/$EXECUTABLE" ./

```suggestion
      for executable in ${escapeShellArgs finalAttrs.setuidApps}
      do
        mv -- "$executable" "$executable-nosetuid"
        ln -s "/run/wrappers/bin/$executable" ./
```
