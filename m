From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rivalcfg: init at 3.6.0
Date: Tue, 13 Aug 2019 17:31:37 +0000
Message-ID: <66534.rc313521671@nixpkgs.nixlore.dev>
In-Reply-To: <66534.patch.13821cb1c717@nixpkgs.nixlore.dev>
References: <66534@nixpkgs.nixlore.dev> <66534.patch.13821cb1c717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66534#discussion_r313521671
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/rivalcfg/default.nix b/pkgs/misc/rivalcfg/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  checkPhase = "pytest";
> +
> +  postInstall = ''
> +    mkdir -p $out/share/rivalcfg
> +    substitute $src/rivalcfg/data/99-steelseries-rival.rules $out/share/rivalcfg/99-steelseries-rival.rules --replace MODE=\"0666\" "MODE=\"0664\", GROUP=\"mouse\""
> +  '';
> +
> +  meta = with stdenv.lib; {

stdenv was removed
```suggestion
  meta = with lib; {
```
