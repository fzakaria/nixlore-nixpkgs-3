From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Prosody 0.10.0
Date: Mon, 01 Jan 2018 17:04:05 +0000
Message-ID: <32960.rc159159593@nixpkgs.nixlore.dev>
In-Reply-To: <32960.rc159015685@nixpkgs.nixlore.dev>
References: <32960@nixpkgs.nixlore.dev> <32960.rc159015685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32960#discussion_r159159593
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
> @@ -27,17 +24,17 @@ let
> [...]
> +    sha256 = "1644jy5dk46vahmh6nna36s79k8k668sbi3qamjb4q3c4m3y853l";
>    };
>  
>    communityModules = fetchhg {
>      url = "https://hg.prosody.im/prosody-modules";
> -    rev = "9a3e51f348fe";
> +    rev = "a844d1535c4d";
>      sha256 = "09g4vi52rv0r3jzcm0bsgp4ngqq6iapfbxfh0l7qj36qnajp4vm6";

Strangely not, at the time I updated, `nix-prefetch-hg https://hg.prosody.im/prosody-modules` returned the checksum that was already there. No idea how that could happen, but the build worked. 🤔

Just updated the `communityModules` again when resolving the merge conflicts, now the checksum changed. Maybe the prosody module hosting was broken or something…
