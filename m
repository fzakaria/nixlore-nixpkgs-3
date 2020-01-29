From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] sane module: support overriding config files
Date: Wed, 29 Jan 2020 14:22:34 +0000
Message-ID: <78773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78773
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

Currently, sane configuration cannot be overridden, because backends cannot contain colliding files.
This update allows collisions, and takes the latest file in the list of backends.

See https://discourse.nixos.org/t/l355-epson-wifi-scanner/5543/8

This is a bit hacky, but will be very helpful in a first approach, before someone rewrites this module thoroughly.

TODO: This seems like a good canditate for buildEnv. Is it really important that subdirs are not traversed ? The code dates back to 2014-2016, so maybe the reason is just legacy.

/cc @ttuegel, @abbradar for info

###### Things done

- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78773
base-commit: 13a4b486b919ea82ceb0c6b010c357ab62ee3b06
