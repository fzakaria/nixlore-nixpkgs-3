From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-my: init at 1.1.2
Date: Mon, 21 Oct 2019 19:47:20 +0000
Message-ID: <71378.rc337205518@nixpkgs.nixlore.dev>
In-Reply-To: <71378.patch.ddb272bf1d73@nixpkgs.nixlore.dev>
References: <71378@nixpkgs.nixlore.dev> <71378.patch.ddb272bf1d73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71378#discussion_r337205518
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-my/default.nix b/pkgs/applications/version-management/git-and-tools/git-my/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    rev = version;
> +    sha256 = "0jji5zw25jygj7g4f6f3k0p0s9g37r8iad8pa0s67cxbq2v4sc0v";
> +  };
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    install -Dm755 -t "$out"/bin ./git-my

```suggestion
    runHook preInstall
    install -Dm755 -t "$out"/bin ./git-my
    wrapProgram $out/bin \
      --prefix PATH : ${git}/bin
```
