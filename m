From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: Simplify unit script names
Date: Fri, 17 Apr 2020 10:41:34 +0000
Message-ID: <85428.c615176330@nixpkgs.nixlore.dev>
In-Reply-To: <85428@nixpkgs.nixlore.dev>
References: <85428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85428#issuecomment-615176330
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the discussion, it seems that people just like seeing `unit-script` in their `/nix/store` paths, is that right? In this case a solution I can propose is to use `writeTextFile` and add `unit-script` in the derivation name, but not in the script file name.

(However, personally I would prefer not to do this to keep things simple.)

cc @fpletz @globin @grahamc
