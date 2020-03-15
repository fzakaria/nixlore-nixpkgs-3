From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixed apparmor module issue #26463
Date: Sun, 15 Mar 2020 23:11:27 +0000
Message-ID: <82659.rc392723660@nixpkgs.nixlore.dev>
In-Reply-To: <82659.rc392698451@nixpkgs.nixlore.dev>
References: <82659@nixpkgs.nixlore.dev> <82659.rc392698451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82659#discussion_r392723660
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/apparmor.nix b/nixos/modules/security/apparmor.nix
> @@ -29,6 +39,577 @@ in
> [...]
> +     environment.etc."apparmor/parser.conf".text = ''
> +      Optimize=compress-fast
> +      ${cfg.extraParserConfig}
> +    '';
> +
> +     # Pretty much everything in here, is there to
> +     # prevent apparmor utilities from crashing.
> +     environment.etc."apparmor/logprof.conf".text =

Well the apparmor and apparmor-profiles package does not provide these files. I have them from here https://gitlab.com/apparmor/apparmor/-/tree/master/utils%2Ftest should we create a package only for these files? Seems a bit overkill to me.
