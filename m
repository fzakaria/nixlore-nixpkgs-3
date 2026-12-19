From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sssd: wait between restarts
Date: Sat, 19 Dec 2026 03:39:55 +0000
Message-ID: <602259.rc4985990590@nixpkgs.nixlore.dev>
In-Reply-To: <602259.patch.7095fda04162@nixpkgs.nixlore.dev>
References: <602259@nixpkgs.nixlore.dev> <602259.patch.7095fda04162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602259#discussion_r4985990590
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1750,6 +1750,7 @@ in
>    ssh-audit = runTest ./ssh-audit.nix;
>    sshwifty = runTest ./web-apps/sshwifty/default.nix;
>    sslh = runTest ./sslh.nix;
> +  sssd-late-environment-file = runTest ./sssd-late-environment-file.nix;

sssd-late-environment-file is quite specific for a top-level test name, and the test mostly exercises systemd's own restart/start-limit behavior rather than sssd itself.

Ideally we would have an sssd test that covers sssd's actual functionality.
