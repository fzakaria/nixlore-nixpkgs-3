From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zoneminder: 1.32.3 -> 1.34.3
Date: Sun, 09 Feb 2020 18:35:10 +0000
Message-ID: <79488.c583877797@nixpkgs.nixlore.dev>
In-Reply-To: <79488@nixpkgs.nixlore.dev>
References: <79488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79488#issuecomment-583877797
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse It looks like we can run `zmupdate.pl` on startup. I originally thought it might be a problem since the script is interactive by default--but the `-nointeractive` flag works for our use. The script doesn't do anything if the database is already at the current version.

Just added a commit addressing this. I've tested upgrading from `1.32.3` to `1.34.2` in a VM and it seems to work fine.
