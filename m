From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dhparams module: do not recursively remove all directories in the path
Date: Thu, 09 Mar 2017 10:49:44 +0000
Message-ID: <23661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23661
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should fix https://github.com/NixOS/nixpkgs/issues/23508 .

I wanted to go with the solution advised (ie. remove the cleanup service), then noticed this would generate unsound behavior, like:
```nix
{
services.nginx = { enable = true; sshDhparam = "${security.dhparams.path}/nginx.pem"; };
# nginx fails to start

# Add the following
security.dhparams.params = { nginx = 3072; };
# nixos-rebuild, nginx successfully starts

# Remove the security.dhparams.params
# nixos-rebuild, nginx still successfully starts, even if the derivation is exactly the same as before adding the dhparams
}
```

So I think there is no choice but to leave this service even when no dhparams are being generated (it's literally a mkdir followed by a rmdir in this case, run only at startup, so not really costly imho). However, I removed the `-p` here, as anyway the default `path` is not really designed to be changed, and it may try to remove directories the user wanted to keep (even though no data could be lost as rmdir will refuse to remove non-empty directories).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23661
base-commit: 3ea16e98b4722a86ccc38939100390b7abdfe72e
