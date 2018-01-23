From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-installer: retry setting password on mismatch
Date: Tue, 23 Jan 2018 19:35:49 +0000
Message-ID: <34058.c359904665@nixpkgs.nixlore.dev>
In-Reply-To: <34058@nixpkgs.nixlore.dev>
References: <34058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34058#issuecomment-359904665
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just passing this through shellcheck:
```sh
Line 12:
    echo "Wrong password - Attempt $(expr $ATTEMPT + 1) of $MAX_PASSWD_ATTEMPTS."
                                     ^-- SC2003: expr is antiquated. Consider rewriting this using $((..)), ${} or [[ ]].
                                          ^-- SC2086: Double quote to prevent globbing and word splitting.
```
Looks good otherwise. I'll try it soon.
