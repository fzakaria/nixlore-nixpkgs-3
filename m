From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] notion-calendar-app: init at 1.144.0
Date: Fri, 20 Nov 2026 09:47:56 +0000
Message-ID: <587863.rc4640935654@nixpkgs.nixlore.dev>
In-Reply-To: <587863.patch.5d52d91ee760@nixpkgs.nixlore.dev>
References: <587863@nixpkgs.nixlore.dev> <587863.patch.5d52d91ee760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587863#discussion_r4640935654
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120094756.X8kKexZNfDp0gdUL1vrgQN9vLTxhOHDc4eGlprmkjGQ@z>

> diff --git a/pkgs/by-name/no/notion-calendar-app/package.nix b/pkgs/by-name/no/notion-calendar-app/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    mkdir -p $out/Applications
> +    mv Notion\ Calendar.app $out/Applications
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Time, scheduling, and tasks — all in one beautiful calendar.";

Nit: Keep the description neutral and drop the trailing period

(see the `meta.description` guidelines in pkgs/README.md):


```suggestion
    description = "Calendar app integrated with Notion";
```
