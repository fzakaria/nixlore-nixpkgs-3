From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/acme: force-renewing certificates is unreasonably difficult
Date: Tue, 03 Mar 2020 16:58:20 +0000
Message-ID: <81634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81634
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now, the only way I've found that works is to set `validMinDays = 999;` to force the renewal. This wouldn't matter so much (it's usually only necessary if you e.g. tweak certificate options like OCSP Must-Staple) if not for the fact that [Let's Encrypt screwed up](https://arstechnica.com/information-technology/2020/03/lets-encrypt-revoking-https-certs-due-to-certificate-authority-bug/) and now a bunch of people have to do it by tomorrow, which they won't. Oops.

I'm filing this as an issue rather than a PR in part because I'm not really sure what the a good interface would be here; the best thing I can imagine is something like `nix run -f '<nixpkgs/nixos>' something -c force-renew-certs`, which seems weird. Does anyone know of prior precedent for interfaces here?

cc @aanderse @arianvp @m1cr0man @yegortimoshenko

## If you just want to know how to force-renew your certificates this time

Add `security.acme.validMinDays = 999;` to your configuration and run a `nixos-rebuild switch`. This may or may not automatically renew the certificate depending on your nixpkgs version; to make sure, do `systemctl start 'acme-*.service'`. **Make sure to remove the `validMinDays` option and run `nixos-rebuild switch` again afterwards,** or you'll hammer the Let's Encrypt servers for a renewal every day!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81634
