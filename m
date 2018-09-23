From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] autoPatchelfHook: do not patch statically linked files
Date: Sun, 23 Sep 2018 17:34:57 +0000
Message-ID: <47222.c423833332@nixpkgs.nixlore.dev>
In-Reply-To: <47222@nixpkgs.nixlore.dev>
References: <47222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47222#issuecomment-423833332
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314: Replacing [`[[ "$magic" =~ ELF ]]`](https://github.com/NixOS/nixpkgs/blob/e39a73cc55bf6fb9559d9d51e1959a5340c2510b/pkgs/stdenv/generic/setup.sh#L214) by `[ "$magic" = "$(echo -ne "\x7fELF")" ]` should work better however and also doesn't need to fork.
