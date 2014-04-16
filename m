From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: http-only, and https-enabled mirror list for tarballs.nixos.org
Date: Wed, 16 Apr 2014 08:13:54 +0000
Message-ID: <2289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2289
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tarballs.nixos.org domain is a single point of failure for NixOS, and it should be converted into a mirror://... scheme.

For a subset of these tarballs, namely the tarballs required during the stdenv bootstrapping process, http-only access is a requirement.  The bootstrap process uses a curl that does not support SSL.  For the others, https is also reasonable.  A majority of distribution systems such as github, gdrive and others are now SSL-only so this distinction is important.

I suggest that tarballs.nixos.org is split into two namespaces,
mirror://nixos-http/...  and mirror://nixos/...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2289
