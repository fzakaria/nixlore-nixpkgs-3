From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jftui: init at 0.2.2
Date: Sun, 16 Feb 2020 16:20:47 +0000
Message-ID: <80276.rc379914957@nixpkgs.nixlore.dev>
In-Reply-To: <80276.patch.643a5b481c03@nixpkgs.nixlore.dev>
References: <80276@nixpkgs.nixlore.dev> <80276.patch.643a5b481c03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80276#discussion_r379914957
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/jftui/default.nix b/pkgs/applications/video/jftui/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "jftui";
> +  version = "0.2.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "Aanok";
> +    repo = pname;
> +    rev = "2a65a867c6d4fca4b8b05bf1aedda06d9a3a836a";

```suggestion
    rev = "v${version}";
```
