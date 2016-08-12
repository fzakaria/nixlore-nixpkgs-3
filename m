From: "ibrahimsag" <ibrahimsag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nginx and Acme dependency.
Date: Fri, 12 Aug 2016 10:03:44 +0000
Message-ID: <17686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17686
X-GitHub-Login: ibrahimsag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As i understood,
- nginx depends on acme client to prepare the certificates
- acme client depends on nginx to serve the challenge response.

I might be missing something but i expect acme-client services to not fail on startup. 

Particularly, the following lines are where i think there's a problem.
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/acme.nix#L267-L272

But i couldn't grasp the whole picture.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17686
