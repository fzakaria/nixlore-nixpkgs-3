From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Mon, 30 Jan 2017 10:58:39 +0000
Message-ID: <16654.c276033704@nixpkgs.nixlore.dev>
In-Reply-To: <16654@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#issuecomment-276033704
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @7c6f434c, :-1: on building a separate executable per wrapper. It's super inefficient to build dozens of nearly identical yet slightly different executables. It also pulls in GCC for NixOS configuration changes. Currently that doesn't matter much because GCC is pulled in in lots of places anyway, but the goal is to prevent that (see e.g. 97bfc2fac92d90c668ae1ec078356d0bd0a9ddb7).

Also, the `/var/setuid-wrappers` -> `/run` change should really be done in a separate PR to make this one easier to review.
