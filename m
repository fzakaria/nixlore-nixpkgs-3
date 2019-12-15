From: "robertseaton" <robertseaton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dolt: init at 0.12.0
Date: Sun, 15 Dec 2019 14:48:24 +0000
Message-ID: <75693.rc357983694@nixpkgs.nixlore.dev>
In-Reply-To: <75693.patch.896855f6af2d@nixpkgs.nixlore.dev>
References: <75693@nixpkgs.nixlore.dev> <75693.patch.896855f6af2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75693#discussion_r357983694
X-GitHub-Login: robertseaton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/dolt/default.nix b/pkgs/servers/sql/dolt/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +    modRoot = "./go";
> +    subPackages = [ "cmd/dolt" "cmd/git-dolt" "cmd/git-dolt-smudge" ];
> +    modSha256 = "0fagi529m1gf5jrqdlg9vxxq4yz9k9q8h92ch0gahp43kxfbgr4q";
> +
> +    meta = with lib; {
> +        description = "Relational database with version control and CLI a-la Git.";
> +        homepage = https://github.com/liquidata-inc/dolt;

Unquoted URLs are being phased out. https://github.com/NixOS/rfcs/pull/45
```suggestion
        homepage = "https://github.com/liquidata-inc/dolt";
```
