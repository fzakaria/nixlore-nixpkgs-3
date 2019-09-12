From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: Expose pname & version in meta
Date: Thu, 12 Sep 2019 23:04:48 +0000
Message-ID: <68620.c531039322@nixpkgs.nixlore.dev>
In-Reply-To: <68620@nixpkgs.nixlore.dev>
References: <68620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68620#issuecomment-531039322
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, we need to get the project name somehow, even when `pname` attribute is not set. We could promote it to `meta` only when it is in `attrs` as you suggest but then scripts would still need fall back to `parseDrvName` themselves (or use the pname attribute introduced in https://github.com/NixOS/nix/commit/cd933b22d2041b7efc348dcc09ff255967ffc663). This will at least provide an uniform interface.

On the other hand, going your proposed route route would allow us to consider `meta.pname` vetted, which might be beneficial. Repology could decide to consider packages without `meta.pname` untrusted or drop them altogether. cc @AMDmi3
