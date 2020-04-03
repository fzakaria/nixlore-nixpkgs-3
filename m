From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starting postgresql demands that `/run/postgresql` exists
Date: Fri, 03 Apr 2020 08:29:42 +0000
Message-ID: <83770.c608303207@nixpkgs.nixlore.dev>
In-Reply-To: <83770@nixpkgs.nixlore.dev>
References: <83770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83770#issuecomment-608303207
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai it's impossible to have both, because this directory (`/tmp` or `/run/postgresql`) is compile-time option when building `psql`. When user runs `psql`, how do we know, is he going to connect to local NixOS service, or local `pg_ctl` instance?
