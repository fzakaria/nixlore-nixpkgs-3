From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixed apparmor module issue #26463
Date: Sun, 15 Mar 2020 23:15:41 +0000
Message-ID: <82659.rc392723983@nixpkgs.nixlore.dev>
In-Reply-To: <82659.rc392698645@nixpkgs.nixlore.dev>
References: <82659@nixpkgs.nixlore.dev> <82659.rc392698645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82659#discussion_r392723983
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/apparmor.nix b/nixos/modules/security/apparmor.nix
> @@ -29,6 +39,577 @@ in
> [...]
> +     # prevent apparmor utilities from crashing.
> +     environment.etc."apparmor/logprof.conf".text =
> +      builtins.replaceStrings
> +      [
> +        "/usr"
> +      ]
> +      [
> +        "/nix/store/*"

These configuration files do not affect the behaviour of apparmor itself and only affect the apparmor-utils. They use the [globs] in parser.conf to add asterisks where needed when they generate a rule for you through aa-logprof.
The severity.db will be used by aa-logprof to grade the severity of binaries and display them to the user.
