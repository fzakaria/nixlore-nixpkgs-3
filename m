From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnupg21: 2.1.12 -> 2.1.13
Date: Mon, 27 Jun 2016 11:45:03 +0000
Message-ID: <16446.c228723318@nixpkgs.nixlore.dev>
In-Reply-To: <16446@nixpkgs.nixlore.dev>
References: <16446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16446#issuecomment-228723318
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a note because I've been bitten by this: This version moves the sockets to `/run/user/$UID/gnupg`. This is relevant for users of the SSH agent functionality because they have to set the `SSH_AUTH_SOCK` environment variable manually.
