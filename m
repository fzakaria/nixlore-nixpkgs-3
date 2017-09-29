From: "The-M1k3y" <The-M1k3y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gogs unable to start with non-default user
Date: Fri, 29 Sep 2017 10:53:21 +0000
Message-ID: <29922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29922
X-GitHub-Login: The-M1k3y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When running gogs with another user than "gogs" the service can not start.

The service creates the data-directory for gogs as the home directory for the user "gogs"instead of the given user with the result, that the service can't access its data.

The same problem might also affect the group setting.

### Steps to reproduce

Setup NixOS with gogs enabled and a custom user via "services.gogs.user" that is not "gogs".
After building the configuration the data directory (default is "/var/lib/gogs") will be owned by gogs:gogs.

## Technical details

* System: NixOS: 17.03.982.b647a67dfe (Gorilla)
* Nix version: 1.11.8
* Nixpkgs version: 17.03.982.b647a67dfe
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29922
