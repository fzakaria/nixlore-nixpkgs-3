From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: More sensible /run/keys behavior in NixOS
Date: Thu, 21 Jun 2018 20:28:49 +0000
Message-ID: <42344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42344
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently NixOS has some special `boot.specialFileSystems` support for creating a RAM FS for `/run/keys`. Unfortunately even though it lives in NixOS and NixOS includes a special "keys" group that is supposed to have access to that folder, support for the feature is sort of neutered without NixOps, which then applies this logic:

https://github.com/NixOS/nixops/blob/884d6c3994b227eb09c307e5d25d6885c9af8220/nixops/backends/__init__.py#L267-L269

To actually make the folder usable to members of the "keys" group. It seems like that logic should live on the NixOS side for those of us who want a reasonable place in RAM to drop certain keys, but don't use NixOps.

cc @edolstra @rbvermaa since I don't really understand the NixOS/NixOps intricacies.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42344
