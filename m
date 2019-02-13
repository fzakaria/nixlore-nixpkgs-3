From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fonts.fontconfig.confPackages does not work for individual fonts
Date: Wed, 13 Feb 2019 01:58:13 +0000
Message-ID: <46323.c463023083@nixpkgs.nixlore.dev>
In-Reply-To: <46323@nixpkgs.nixlore.dev>
References: <46323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46323#issuecomment-463023083
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran into this too.  And we may need to face this soon anyway in order to update to fontconfig 2.13.1 :).

For now my NixOS module dumps its config into `fonts.fontconfig.localConf` :(.

Since `confPackages` seems to be `versionedConfigsAndDragonsBeware` (:P) perhaps an option for adding conf snippets "everywhere" would be useful? Essentially a list version of `localConf`, and burden of ensuring compat with relevant fontconfig versions is on the one writing the config?

(slightly unrelated: is there a command --avail in our fontconfig or elsewhere-- suitable for quick sanity checking fontconfig confs as not obviously malformed? Running this might help avoid the badness of "hope you know what you're doing", maybe.)
