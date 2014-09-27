From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit: support specifying location of public keys for ssh transport
Date: Sat, 27 Sep 2014 21:55:22 +0000
Message-ID: <4004.c57067043@nixpkgs.nixlore.dev>
In-Reply-To: <4004@nixpkgs.nixlore.dev>
References: <4004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4004#issuecomment-57067043
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I guess the above output was from that short time period when git wrapped ssh? When using an ssh URL with fetchgit now I get `error: cannot run ssh: No such file or directory`.)

+1 for having something like an `sshPrivateKey = "/path/to/id_rsa"` argument to fetchgit. That would be nice supplement to fetchgitPrivate, which requires a ssh config file in NIX_PATH, which in turn points to the private key.

However, wouldn't this bring ssh as a hard dependency of fetchgit? Or can it be a "lazy" dependency, only pulled in if "sshPrivateKey" arg is provided?

Further, the private key must not be put in the nix store.
