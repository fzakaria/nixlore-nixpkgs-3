From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [RFC] nixpkgs/tests: create nixos-independent PoC tests
Date: Wed, 14 Mar 2018 17:58:23 +0000
Message-ID: <36842.c373117816@nixpkgs.nixlore.dev>
In-Reply-To: <36842@nixpkgs.nixlore.dev>
References: <36842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842#issuecomment-373117816
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> would it signal the intention to break things better if I replace lib/default.nix with many separate files in temprorary-helpers/

Yes, that sounds sensible; only exporting the necessary parts from the `default.nix` attribute set would be the other half (i.e. use `let … in { oneortwofunctions }`).
