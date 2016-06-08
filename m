From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: fixed gnulib in libpipeline and man-db
Date: Wed, 08 Jun 2016 20:24:22 +0000
Message-ID: <15883.c224716079@nixpkgs.nixlore.dev>
In-Reply-To: <15883@nixpkgs.nixlore.dev>
References: <15883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15883#issuecomment-224716079
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin looks like the missing _database symbol is only is only used in `libdb/db_lookup.c` and `libdb/db_ver.c` for debugging purposes.
I guess it might be ok just to replace those with an empty string.
