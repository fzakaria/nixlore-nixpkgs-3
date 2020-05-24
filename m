From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prosody: add passthru tests
Date: Sun, 24 May 2020 19:23:53 +0000
Message-ID: <88807.rc429666925@nixpkgs.nixlore.dev>
In-Reply-To: <88807.patch.ac9a44eff9d4@nixpkgs.nixlore.dev>
References: <88807@nixpkgs.nixlore.dev> <88807.patch.ac9a44eff9d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88807#discussion_r429666925
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
> @@ -71,7 +72,13 @@ stdenv.mkDerivation rec {
> [...]
>      '';
>  
> -  passthru.communityModules = withCommunityModules;
> +  passthru = {
> +    communityModules = withCommunityModules;
> +    tests = {
> +      mainTest = nixosTests.prosody;
> +      mysqlTest = nixosTests.prosodyMysql;

```suggestion
      main = nixosTests.prosody;
      mysql = nixosTests.prosodyMysql;
```
