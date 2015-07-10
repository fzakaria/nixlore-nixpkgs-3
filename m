From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: don't generate sshd keys with DSA or ECDSA algorithms by default
Date: Fri, 10 Jul 2015 18:25:25 +0000
Message-ID: <7939.c120487300@nixpkgs.nixlore.dev>
In-Reply-To: <7939@nixpkgs.nixlore.dev>
References: <7939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7939#issuecomment-120487300
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we only want to impact new installations, it seems easiest to add those two lines to the generated default config. It's some clutter, however. This `compatVersion` is a more general approach &ndash; do we have more of such examples where changing semantics is only desirable on-demand?

Another simple way: would it really be a problem to merge this on master and document in release notes for 15.07 (and perhaps send a ML message around merge time)?
