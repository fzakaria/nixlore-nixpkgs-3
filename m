From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Initial VDR integration
Date: Fri, 21 Dec 2018 13:21:09 +0000
Message-ID: <32050.rc243579156@nixpkgs.nixlore.dev>
In-Reply-To: <32050.patch.9c89ec6ae710@nixpkgs.nixlore.dev>
References: <32050@nixpkgs.nixlore.dev> <32050.patch.9c89ec6ae710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32050#discussion_r243579156
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vdr/plugins.nix b/pkgs/applications/video/vdr/plugins.nix
> @@ -0,0 +1,328 @@
> [...]
> +    buildInputs = [ vdr ];
> +
> +    installFlags = [ "DESTDIR=$(out)" ];
> +
> +    src = fetchFromGitHub {
> +      repo = "vdr-plugin-${name}";
> +      owner = "FernetMenta";
> +      rev = "refs/tags/v${version}";

```suggestion
      rev = "v${version}";
```
