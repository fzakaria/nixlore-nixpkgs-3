From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use upstream tmpfiles.d
Date: Wed, 16 May 2018 13:45:34 +0000
Message-ID: <40594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40594
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, NixOS modules define tmpfiles.d manually using `systemd.tmpfiles.rules` option. Many packages provide the configuration files, though, so it would make sense to reuse them.

The easiest method would be manually adding the files to `/etc`, e.g. `environment.etc."tmpfiles.d/rkt.conf".source = "${pkgs.rkt}/lib/tmpfiles.d/rkt.conf";`, but automating it the same way services are installed would probably make more sense in the long term. `systemd.packages` could recognize at least `${pkg}/etc/tmpfiles.d/*.conf` and `${pkg}/lib/tmpfiles.d/*.conf` files, see `tmpfiles.d(5)`, and install them to `/etc` automatically.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40594
