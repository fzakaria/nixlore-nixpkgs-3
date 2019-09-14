From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.zake: Skip failing test
Date: Sat, 14 Sep 2019 16:46:40 +0000
Message-ID: <68794.rc324430152@nixpkgs.nixlore.dev>
In-Reply-To: <68794.patch.7791dccd3a91@nixpkgs.nixlore.dev>
References: <68794@nixpkgs.nixlore.dev> <68794.patch.7791dccd3a91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68794#discussion_r324430152
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zake/default.nix b/pkgs/development/python-modules/zake/default.nix
> @@ -19,6 +19,10 @@ buildPythonPackage rec {
>    propagatedBuildInputs = [ kazoo six ];
>    buildInputs = [ testtools ];
>    checkPhase = ''
> +    # Skip test - fails with our new kazoo versoin

```suggestion
    # Skip test - fails with our new kazoo version
```
