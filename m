From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mucommander: 0.9.2 -> 0.9.3-3
Date: Mon, 23 Sep 2019 08:22:01 +0000
Message-ID: <69280.rc326993685@nixpkgs.nixlore.dev>
In-Reply-To: <69280.patch.308617eb7e3e@nixpkgs.nixlore.dev>
References: <69280@nixpkgs.nixlore.dev> <69280.patch.308617eb7e3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69280#discussion_r326993685
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mucommander/default.nix b/pkgs/applications/misc/mucommander/default.nix
> @@ -1,21 +1,23 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "mucommander";
>      repo = "mucommander";
> -    rev = version;
> -    sha256 = "1fvij0yjjz56hsyddznx7mdgq1zm25fkng3axl03iyrij976z7b8";
> +    rev = "${version}-${patch}";
> +    sha256 = "13yks3lalla4jpbl9qnvi4swmp049yibga1kmqpbjda08adi4cn1";

I got the a different checksum:


```
hash mismatch in fixed-output derivation '/nix/store/ls186qmbqva0jkxq2p8xclwhgbl3fa35-source':
  wanted: sha256:13yks3lalla4jpbl9qnvi4swmp049yibga1kmqpbjda08adi4cn1
  got:    sha256:1zhglsx3b5k6np3ppfkkrqz9wg0j7ip598xxfgn75gjl020w0can
```
