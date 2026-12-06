From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nightcap: init at 0.6.0
Date: Sun, 06 Dec 2026 13:07:53 +0000
Message-ID: <595036.rc4816887945@nixpkgs.nixlore.dev>
In-Reply-To: <595036.patch.8ed006ee702e@nixpkgs.nixlore.dev>
References: <595036@nixpkgs.nixlore.dev> <595036.patch.8ed006ee702e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595036#discussion_r4816887945
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206130753.-qGl8vpW1bGw6suII8JKPgPb6NSl-kPt0g-ACFvTseA@z>

> diff --git a/pkgs/by-name/ni/nightcap/package.nix b/pkgs/by-name/ni/nightcap/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +
> +    ln -s $out/bin/mocktail $out/bin/nightcap
> +  '';
> +
> +  meta = {
> +    description = "Android x86-64 Roblox compatibility runtime for Linux";
> +    homepage = "https://github.com/CoderDayton/nightcap";
> +    changelog = "https://github.com/CoderDayton/nightcap/releases/tag/v${finalAttrs.version}";

`changelog = "https://github.com/CoderDayton/nightcap/releases/tag/${finalAttrs.src.tag}";`
