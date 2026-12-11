From: "WitteShadovv" <WitteShadovv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-lumo-code: init at 0.6.9
Date: Fri, 11 Dec 2026 10:11:48 +0000
Message-ID: <600453.rc4886229253@nixpkgs.nixlore.dev>
In-Reply-To: <600453.rc4882635506@nixpkgs.nixlore.dev>
References: <600453@nixpkgs.nixlore.dev> <600453.rc4882635506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600453#discussion_r4886229253
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211101148.TeaPCm5J-BKWLk6UmnzvPlGPcFo5Y2JwfWbFH8Jsp2Y@z>

> diff --git a/pkgs/by-name/pr/proton-lumo-code/package.nix b/pkgs/by-name/pr/proton-lumo-code/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +        };
> +    updateScript = ./update.sh;
> +  };
> +
> +  meta = {
> +    description = "Terminal coding agent built on Lumo, Proton's AI assistant";
> +    homepage = "https://proton.me/lumo/code";
> +    license = lib.licenses.gpl3Plus;

I'm not sure as the pkgs/README.md says this:

> meta.license must be set and match the upstream license.
> If there is no upstream license, meta.license should default to lib.licenses.unfree.
> If in doubt, try to contact the upstream developers for clarification.

and Proton uses the gpl3Plus license for Lumo Code: https://github.com/ProtonLumo/lumo-code?tab=GPL-3.0-1-ov-file

I'm happy to change it if it's needed and even happier if Proton releases the crates as they promised.
