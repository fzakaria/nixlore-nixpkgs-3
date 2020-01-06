From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NTPSec
Date: Mon, 06 Jan 2020 05:33:43 +0000
Message-ID: <63821.rc363163301@nixpkgs.nixlore.dev>
In-Reply-To: <63821.patch.34709cb7b7be@nixpkgs.nixlore.dev>
References: <63821@nixpkgs.nixlore.dev> <63821.patch.34709cb7b7be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63821#discussion_r363163301
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ntpsec/default.nix b/pkgs/tools/networking/ntpsec/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +let
> +  python = pythonPackages.python;
> +
> +  withSeccomp = stdenv.isLinux && (stdenv.isi686 || stdenv.isx86_64);
> +in
> +
> +stdenv.mkDerivation rec {
> +  name = "ntpsec-${version}";

```suggestion
  pname = "ntpsec";
```
