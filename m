From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Adds cdpfgl programs into nix.
Date: Wed, 11 Oct 2017 17:45:07 +0000
Message-ID: <30291.rc144085041@nixpkgs.nixlore.dev>
In-Reply-To: <30291.rc144029020@nixpkgs.nixlore.dev>
References: <30291@nixpkgs.nixlore.dev> <30291.rc144029020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30291#discussion_r144085041
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/cdpfgl/default.nix b/pkgs/applications/backup/cdpfgl/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  };
> +  
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/dupgit/sauvegarde;
> +    description = "Continuous data protection for GNU/Linux (cdpfgl).";
> +    maintainers = "Olivier Delhomme";
> +    license = licenses.gpl3;
> +    platforms = platforms.linux;

Just add yourself as `dupbit` to `lib/maintainers.nix` and add yourself to this package:

```
  meta = {
    maintainers = [ dupgit ];
  };
```

As a consequence you will receive emails from hydra, when something regarding the build went wrong.  We may consult you, when people are making changes to this package like applying updates. I have also summarized all information here: https://nixos.wiki/wiki/Get_Involved#Becoming_a_Nixpkgs_maintainer
