From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env -i python2 python3 failed due to bin/2to3
Date: Fri, 07 Nov 2014 11:11:50 +0000
Message-ID: <4860.c62128783@nixpkgs.nixlore.dev>
In-Reply-To: <4860@nixpkgs.nixlore.dev>
References: <4860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4860#issuecomment-62128783
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing `2to3` from python2 is a bit extreme, no? I think it suffices to mark the python2 derivation with `meta.priority = "20"` to make the version from python3 take precedence.
