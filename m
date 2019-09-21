From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why is our default PostgreSQL version 9.6? Shouldn't it be version 11?
Date: Sat, 21 Sep 2019 07:34:21 +0000
Message-ID: <69141.c533776318@nixpkgs.nixlore.dev>
In-Reply-To: <69141@nixpkgs.nixlore.dev>
References: <69141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69141#issuecomment-533776318
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made a PR for that... If you think it's too rush to include it to 19.09, then I can delay it to 20.03

As for `pkgs.postgresql`, it really shouldn't be used. It should be split to `server`, `client` and `libpq`, and `client`/`libpq` may be continuosly updated, but `server` should be used only with explicit version.

But this server/client split is not straightforward, so it was not yet done.
