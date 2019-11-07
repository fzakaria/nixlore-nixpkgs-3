From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: Expose pname & version in meta
Date: Thu, 07 Nov 2019 10:35:05 +0000
Message-ID: <68620.c551021685@nixpkgs.nixlore.dev>
In-Reply-To: <68620@nixpkgs.nixlore.dev>
References: <68620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68620#issuecomment-551021685
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is a good idea because it creates the possibility of the attributes in the derivation being inconsistent with the ones in `meta`. (In other words, it denormalizes the derivation, providing possibly conflicting sources of truth.)
