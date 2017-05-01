From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv-generic: add meta attribute checking
Date: Mon, 01 May 2017 15:47:21 +0000
Message-ID: <25304.c298358688@nixpkgs.nixlore.dev>
In-Reply-To: <25304@nixpkgs.nixlore.dev>
References: <25304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25304#issuecomment-298358688
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin speed of evaluation is something visible via `nix-env -qa`; and also `nix-env -i` which shouldn't be used ever but oh well…

If you want a quick measurement, try measuring `test-eval-release.sh`, I think it should be a close proxy.

By the way, maybe the check should be done inside the tarball build, like the warning checks? Tarball failures block the channel, so they do get noticed…

(I did have to do some fixes because of this check being introduced, and I do like this check in general)
