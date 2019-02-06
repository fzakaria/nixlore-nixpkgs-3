From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger: 3.1.1 -> 3.1.2
Date: Wed, 06 Feb 2019 17:29:57 +0000
Message-ID: <55295.rc254372106@nixpkgs.nixlore.dev>
In-Reply-To: <55295.patch.783c46531be2@nixpkgs.nixlore.dev>
References: <55295@nixpkgs.nixlore.dev> <55295.patch.783c46531be2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55295#discussion_r254372106
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ledger/default.nix b/pkgs/applications/office/ledger/default.nix
> @@ -3,14 +3,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner  = "ledger";
>      repo   = "ledger";
> -    rev    = "v${version}";
> -    sha256 = "1j4p7djkmdmd858hylrsc3inamh9z0vkfl98s9wiqfmrzw51pmxp";
> -    fetchSubmodules = true;
> +    rev    = "${version}";

```suggestion
    rev    = version;
```
