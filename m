From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi-mpd: init at 1.1.0
Date: Sun, 29 Sep 2019 12:00:18 +0000
Message-ID: <69877.rc329351052@nixpkgs.nixlore.dev>
In-Reply-To: <69877.patch.499deedb8659@nixpkgs.nixlore.dev>
References: <69877@nixpkgs.nixlore.dev> <69877.patch.499deedb8659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69877#discussion_r329351052
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/rofi-mpd/default.nix b/pkgs/applications/audio/rofi-mpd/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +python37Packages.buildPythonApplication rec {
> +  pname = "rofi-mpd";
> +  version = "1.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "JakeStanger";
> +    repo = "Rofi_MPD";
> +    rev = "168f3e7205761c960abd9b44c83f109cefcb9c2c";

```suggestion
    rev = "v${version}";
```
