From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ipfs tests are broken
Date: Wed, 04 Dec 2019 22:26:44 +0000
Message-ID: <74000.c561868090@nixpkgs.nixlore.dev>
In-Reply-To: <74000@nixpkgs.nixlore.dev>
References: <74000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74000#issuecomment-561868090
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I tested `0bf5907aa9494bb341ce65fa526e7b831ae26f10~` and `0bf5907aa9494bb341ce65fa526e7b831ae26f10` and the issue is also seen in 0.4.21 with the same errors.
I'm not an expert on ipfs, but it appears that the issue is not with the package itself. Perhaps the `defaultMode = "norouting";` conflicts with `autoMount = true;` here.

cc @mguentner as the author of the test
