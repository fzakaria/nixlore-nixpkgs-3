From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postgresql fails to start
Date: Wed, 27 Nov 2019 23:28:48 +0000
Message-ID: <74357.c559284722@nixpkgs.nixlore.dev>
In-Reply-To: <74357@nixpkgs.nixlore.dev>
References: <74357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74357#issuecomment-559284722
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a similar issue recently and fixed it by deleting `/var/lib/postgresql`.

Because of this I totally overlooked what actually caused it to crash: `authentication = pkgs.lib.mkForce "host all all 127.0.0.1/32 trust";`
