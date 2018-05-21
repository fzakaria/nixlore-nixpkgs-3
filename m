From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: security.acme
Date: Mon, 21 May 2018 09:17:39 +0000
Message-ID: <40874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40874
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

on 18.03 we see that the `postRun` hook is not executed and therefore the services to be reloaded/restarted are not reloaded/restarted and keep running with the initial selfsigned certificates or with the old ones which are about to run out.

is there a good reason for having a https://github.com/NixOS/nixpkgs/blame/164ead312e6c1c7eb455cbcd251cb7b603eef298/nixos/modules/security/acme.nix#L183

instead of just doing the reload/restart from here https://github.com/NixOS/nixpkgs/blame/164ead312e6c1c7eb455cbcd251cb7b603eef298/nixos/modules/security/acme.nix#L180

my suspicion is that the shared variable `/tmp/lastExitCode`, because of using `privateTmp`, has vanished and thus the postRun is never executed on our 18.03 servers.

we are using it with `nixcloud.TLS` and the generated `security.acme` scripts look exactly like they should be but as i mentioned the restart/reload is never executed altough valid let's encrypt certificates were retrieved. 

i removed the certificates and started the query anew just to make sure -> again, no reload/restart

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40874
