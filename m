From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Generate /etc/passwd and /etc/group statically
Date: Tue, 18 Feb 2014 14:53:48 +0000
Message-ID: <1076.c35391171@nixpkgs.nixlore.dev>
In-Reply-To: <1076@nixpkgs.nixlore.dev>
References: <1076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1076#issuecomment-35391171
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I just realised that it's a serious problem that you are now required to specify uids for users, even if mutableUsers is true. This makes specification of users non-compositional. Take for instance the Hydra module (https://github.com/NixOS/hydra/blob/master/hydra-module.nix), which is not part of NixOS. It specifies a `hydra` user account, but it does not specify a uid because it's impossible for it to give a unique uid. So this module no longer works.

IMHO, if mutableUsers is true, we should fall back to calling `useradd`, or generate a fresh uid in some other way.
