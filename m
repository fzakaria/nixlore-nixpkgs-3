From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Addded support for ./doc, ./lib files, added (pre|post)Install support.
Date: Sat, 20 Apr 2013 19:33:05 +0000
Message-ID: <466.c16709932@nixpkgs.nixlore.dev>
In-Reply-To: <466@nixpkgs.nixlore.dev>
References: <466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466#issuecomment-16709932
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You cannot change the `haskellPackages.ghc` attribute if you want to avoid re-builds, because that's what the cabal builder is referring to for internal builds. With this patch applied, all builds are run with the "outer-wrapper", which is what we wanted to avoid IMHO.
