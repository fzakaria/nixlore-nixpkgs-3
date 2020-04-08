From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starting postgresql demands that `/run/postgresql` exists
Date: Wed, 08 Apr 2020 16:28:42 +0000
Message-ID: <83770.c611059021@nixpkgs.nixlore.dev>
In-Reply-To: <83770@nixpkgs.nixlore.dev>
References: <83770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83770#issuecomment-611059021
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai it comes from both. Say we create a wrapper for default `pg_ctl`, which set `-o "-k /tmp"`. Servers starts normally. User then tries to connect to it using `psql`. psql says servers is not started.

I agree this wrapper may remove the problem when you don't need local `psql` or any other local `libpq`. It's just wrappers are bad, and better to set it to use `$XDG_RUNTIME_DIR`, not `/tmp`.
