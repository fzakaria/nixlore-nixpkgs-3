From: "pukkamustard" <pukkamustard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nginx with ACME and custom `security.acme.directory`
Date: Tue, 13 Mar 2018 08:30:38 +0000
Message-ID: <36901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36901
X-GitHub-Login: pukkamustard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Nginx always gets its keys for ACME enabled virtual hosts from `/var/lib/acme/$cert`:

https://github.com/NixOS/nixpkgs/blob/1bb0ecde4f46ca061b55b42b15e51f24c8dc3e39/nixos/modules/services/web-servers/nginx/default.nix#L16-L17

 When setting a custom `security.acme.directory` however, the ACME service writes certificates and keys to the custom location which nginx does not know about:

https://github.com/NixOS/nixpkgs/blob/1bb0ecde4f46ca061b55b42b15e51f24c8dc3e39/nixos/modules/security/acme.nix#L175

Nginx can not read keys and certificates.

### Steps to reproduce

Create a nginx virtual host with `enableACME` option and set `security.acme.directory` to something else than `/var/lib/acme`.

Nginx will not be able to find keys and certificates.

## Possible fixes

Use `security.acme.config` when creating nginx configuration (is this possible?) or add note to `enableACME` option documentation indicating the issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36901
