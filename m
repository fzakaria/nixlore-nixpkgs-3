From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add 'extraQemuOpts' to makeTest
Date: Wed, 14 Dec 2016 17:53:53 +0000
Message-ID: <21098.rc92450269@nixpkgs.nixlore.dev>
In-Reply-To: <21098.rc92409251@nixpkgs.nixlore.dev>
References: <21098@nixpkgs.nixlore.dev> <21098.rc92409251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21098#discussion_r92450269
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing.nix b/nixos/lib/testing.nix
> @@ -114,14 +115,16 @@ rec {
> [...]
>            wrapProgram $out/bin/nixos-run-vms \
>              --add-flags "$vms" \
>              ${lib.optionalString enableOCR "--prefix PATH : '${ocrProg}/bin'"} \
>              --set tests 'startAll; joinAll;' \
>              --set VLANS '${toString vlans}' \
> -            ${lib.optionalString (builtins.length vms == 1) "--set USE_SERIAL 1"}
> +            ${lib.optionalString (builtins.length vms == 1) "--set USE_SERIAL 1"} \
> +            ${lib.optionalString (extraQemuOpts != null) ''--set QEMU_OPTS "${extraQemuOpts}"''}

Done :)
