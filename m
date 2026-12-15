From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docuseal: update gems (rails 8.1.3.1 -> 8.1.4.1)
Date: Tue, 15 Dec 2026 21:57:33 +0000
Message-ID: <602644.c7751177119@nixpkgs.nixlore.dev>
In-Reply-To: <602644@nixpkgs.nixlore.dev>
References: <602644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602644#issuecomment-7751177119
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry.  I don't even use Ruby - was just trying to get these bumped to a version whose mere presence doesn't trigger robobugs.  Agent told me it had tested enough and that clearly wasn't true.

Sounds like the newest docuseal isn't compatible with the version of pdfium in nixpkgs, so the agent reduced its scope and just bumped the rails dependency:

-----

  - `nix-build -A docuseal` passed (`/nix/store/b3vjcwk5sjpzpxqn2qz32vv28gznxjdp-docuseal-3.2.0`).
  - `bin/rails runner 'Rails.application.eager_load!; ...'` passed (`Pdfium` loaded cleanly against `pdfium 8110`, `ActiveStorage=8.1.4.1`, `Rails=8.1.4.1`).
  - Booted live `bin/rails server` on `127.0.0.1:13456` with `RAILS_ENV=production` and verified `curl -sSf -H 'Host: docuseal' http://127.0.0.1:13456/setup` returned `<title>\n  DocuSeal | Open Source Document Signing\n</title>` (matching `nixosTests.docuseal-sqlite`).
  - `nix-instantiate -A nixosTests.docuseal-sqlite -A nixosTests.docuseal-psql` passed.
