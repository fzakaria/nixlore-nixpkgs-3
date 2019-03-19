From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] replace deprecated usage of PermissionsStartOnly (part 2)
Date: Tue, 19 Mar 2019 21:02:30 +0000
Message-ID: <56265.c474583147@nixpkgs.nixlore.dev>
In-Reply-To: <56265@nixpkgs.nixlore.dev>
References: <56265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56265#issuecomment-474583147
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropping the link to an old comment here here, in case it gets lost again during rebases:

https://github.com/NixOS/nixpkgs/pull/56265#discussion_r264064056

TLDR:
`tmpfiles` is a very unlucky name - these directories are really not temporary, and could be used if `StateDirectory`, `RuntimeDirectory` and `ConfigurationDirectory` aren't enough, (or more complex directory layouts inside need to be created or shared across multiple units)
