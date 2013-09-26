From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable exec symlink resolution for PostgreSQL 9.2
Date: Thu, 26 Sep 2013 08:06:43 +0000
Message-ID: <686.c25150221@nixpkgs.nixlore.dev>
In-Reply-To: <686@nixpkgs.nixlore.dev>
References: <686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/686#issuecomment-25150221
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@falsifian If you link `psql` then things are fine, because that binary isn't used to determine where plugins are. However, if you symlink the server itself, then I imagine yes - plugins and the like won't work. But this seems unlikely.

I'm afraid I'm not quite understanding the `@MYPATH@` stuff - is that something specific to Nix?

I should note as a data point, I've been running with these patches for months and have had no problems. I use a variety of plugins - both in nixpkgs and outside.
