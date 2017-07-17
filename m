From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nginx module doesn't support vhosts on both regular and ssl
Date: Mon, 17 Jul 2017 09:53:38 +0000
Message-ID: <27442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27442
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When, on a vhost, you specify `enableAcme` but not `forceSSL`, the HTTP server won't have the vhost defined and the ACME challenge will fail. `enableAcme` only works with `forceSSL`.

In general, vhosts have no way to be both on and off SSL, you need to double the specification.

I propose that vhosts can be either http-only (default), https-only (current `enableSSL`), http+https (not possible) or http=>https (`forceSSL`). I think `enableSSL` should be http+https, and for https-only you should also specify e.g. `sslOnly`.

Furthermore, `enableAcme` should work with `enableSSL` (and complain if neither is set).

### Steps to reproduce

Create a vhost with enableSSL true and enableAcme true.

## Technical details

* System: NixOS: 17.03

/cc @globin @fadenb @rnhmjoj - thoughts?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27442
