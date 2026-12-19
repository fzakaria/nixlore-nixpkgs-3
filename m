From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.wrappers: deny LOCALE_ARCHIVE env var
Date: Sat, 19 Dec 2026 08:05:56 +0000
Message-ID: <604526.r6422459649@nixpkgs.nixlore.dev>
In-Reply-To: <604526@nixpkgs.nixlore.dev>
References: <604526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604526#pullrequestreview-6422459649
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'll write here what i wrote to you in DMs. I think this should be a patch against `UNSECURE_ENVVARS` in our glibc, as that is where we patch in `LOCALE_ARCHIVE` too. Doing this in the wrapper binaries is ultimately doomed when we end up switching to overlayfs (which i still want to do).
