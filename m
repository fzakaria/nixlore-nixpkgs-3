From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] janeStreet: 0.9.0 -> 0.10.0 [WIP]
Date: Mon, 05 Mar 2018 16:42:07 +0000
Message-ID: <35439.c370481738@nixpkgs.nixlore.dev>
In-Reply-To: <35439@nixpkgs.nixlore.dev>
References: <35439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35439#issuecomment-370481738
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possible solution: keep the old `janestreet/default.nix` file around (under a new name, fixing a few version strings that used to be implicit), import it (as before) under a specific attribute (say `janeStreet_0_9_0`) and use this attribute to feed the `bap` derivation (as in `inherit (janeStreet_0_9_0) core_kernel ppx_jane parsexp`).

This shouldn’t introduce regression and allow to update the whole bunch of janestreet libraries.
