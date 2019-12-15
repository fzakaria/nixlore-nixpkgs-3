From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets.externalPlugins.check: init at 0.12.0
Date: Sun, 15 Dec 2019 05:51:24 +0000
Message-ID: <75136.rc357955254@nixpkgs.nixlore.dev>
In-Reply-To: <75136.patch.171ceb38ff4a@nixpkgs.nixlore.dev>
References: <75136@nixpkgs.nixlore.dev> <75136.patch.171ceb38ff4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75136#discussion_r357955254
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/check-plugin.nix b/pkgs/tools/audio/beets/check-plugin.nix
> @@ -0,0 +1,35 @@
> [...]
> +  propagatedBuildInputs = [ flac liboggz mp3val ];
> +
> +  # patch out broken tests
> +  patches = [ ./beet-check-tests.patch ];
> +
> +  # patch out futures dependency, it is only needed for Python2 which we don't
> +  # support.
> +  prePatch =''

```suggestion
  prePatch = ''
```
