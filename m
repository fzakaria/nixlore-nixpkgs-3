From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fuse doesn't work in appimage runned via appimage-run
Date: Fri, 06 Mar 2020 20:37:10 +0000
Message-ID: <81208.c595955059@nixpkgs.nixlore.dev>
In-Reply-To: <81208@nixpkgs.nixlore.dev>
References: <81208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81208#issuecomment-595955059
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It could come from the chrootenv , that both appimageTools.wrapAppImage and appimage-run shared on top of buildFHSUserEnv . If i were you, i'd try to confirm that trying to fusermounting in your setuped fuse chrootenv ... If you confirm that is the issue, you can try to make a native appimage derivation, like example #75392 or #80402  .
