From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: add override/merging capabilities from the module system to the `nixpkgs.config` option
Date: Mon, 16 Mar 2020 10:16:32 +0000
Message-ID: <80582.c599453350@nixpkgs.nixlore.dev>
In-Reply-To: <80582@nixpkgs.nixlore.dev>
References: <80582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80582#issuecomment-599453350
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `unstructuredOption`

If you bundle them up and treat them as a single, potentially nested attribute set, you can leave the choice of nesting semantics to the caller by means of their choice of type for the whole attrset. This also gives the caller more power over merging.
For the implementation, this probably means you have to gather those options separately and you have to add them back in at the last minute, in a special attribute like `config._unstructured` or by means of a caller-supplied function `unstructured -> config -> config`
