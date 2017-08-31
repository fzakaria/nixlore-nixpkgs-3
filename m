From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notion: 3-2015061300 -> 3-2017050501
Date: Thu, 31 Aug 2017 19:25:45 +0000
Message-ID: <28723.rc136426727@nixpkgs.nixlore.dev>
In-Reply-To: <28723.patch.fc0e22b7a78f@nixpkgs.nixlore.dev>
References: <28723@nixpkgs.nixlore.dev> <28723.patch.fc0e22b7a78f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28723#discussion_r136426727
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/notion/default.nix b/pkgs/applications/window-managers/notion/default.nix
> @@ -1,33 +1,45 @@
> [...]
>  
>    buildFlags = "LUA_DIR=${lua} X11_PREFIX=/no-such-path PREFIX=\${out}";
>    installFlags = "PREFIX=\${out}";
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/notion \
> +      --prefix PATH ':' '${xmessage}/bin' \
> +      --prefix PATH ':' '${xterm}/bin'

```
wrapProgram $out/bin/notion \ 
   --prefix PATH ':' '${xmessage}/bin:${xterm}/bin' \
```
