From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edb: init at 1.3.0
Date: Thu, 27 Aug 2020 17:09:23 +0000
Message-ID: <58962.rc478570269@nixpkgs.nixlore.dev>
In-Reply-To: <58962.patch.7765e95402f4@nixpkgs.nixlore.dev>
References: <58962@nixpkgs.nixlore.dev> <58962.patch.7765e95402f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58962#discussion_r478570269
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/edb/default.nix b/pkgs/development/tools/misc/edb/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    # Avoid using leaveDotGit in the fetchFromGitHub options as it is non-deterministic.
> +    mkdir -p src/qhexview/.git
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Cross platform AArch32/x86/x86-64 debugger";
> +    homepage = "https://github.com/eteran/edb-debugger";
> +    license = licenses.gpl2;

```suggestion
    license = licenses.gpl2Plus;
```

https://github.com/eteran/edb-debugger/blob/master/src/CommentServer.h#L8
