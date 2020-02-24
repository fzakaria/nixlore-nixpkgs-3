From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildBazelPackage: poison all the fixed output derivations
Date: Mon, 24 Feb 2020 21:04:02 +0000
Message-ID: <80953.c590547488@nixpkgs.nixlore.dev>
In-Reply-To: <80953@nixpkgs.nixlore.dev>
References: <80953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80953#issuecomment-590547488
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is hard to solve as e.g. bash might be referenced in the fixed output and that regularly changes whenever the the stdenv changes.

I thought `buildBazelPackage` already disallowed all references to store paths in the fixed output, since it sets `allowedRequisites = []`. At least I know it's screamed at me often when I had store paths in it.
