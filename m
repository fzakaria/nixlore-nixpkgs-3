From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coq_HEAD: Update to the latest commit
Date: Sat, 14 Jan 2017 12:12:07 +0000
Message-ID: <21822.c272620391@nixpkgs.nixlore.dev>
In-Reply-To: <21822@nixpkgs.nixlore.dev>
References: <21822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21822#issuecomment-272620391
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you call a constraint? If you expect nix to solve such constraints then I don’t know.

You can check the property you mention with `stdenv.lib.versionAtLeast ocaml.version "4.02.1"`. If this evaluates to false, you can return `null`, throw an error, return a derivation with a `meta.broken` attribute set to true, etc.
