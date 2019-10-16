From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sshping: init at 0.1.4
Date: Wed, 16 Oct 2019 19:18:18 +0000
Message-ID: <71019.rc335662384@nixpkgs.nixlore.dev>
In-Reply-To: <71019.patch.42738dbb9e88@nixpkgs.nixlore.dev>
References: <71019@nixpkgs.nixlore.dev> <71019.patch.42738dbb9e88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71019#discussion_r335662384
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/sshping/default.nix b/pkgs/tools/networking/sshping/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    '';
> +
> +  installPhase = ''
> +      install -Dm755 bin/sshping $out/bin/sshping
> +    '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/spook/sshping;

```suggestion
    homepage = "https://github.com/spook/sshping";
```
