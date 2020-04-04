From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add statements option to replace the ensureDatabases and ensureUsers options
Date: Sat, 04 Apr 2020 16:48:52 +0000
Message-ID: <84146.c609056761@nixpkgs.nixlore.dev>
In-Reply-To: <84146@nixpkgs.nixlore.dev>
References: <84146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84146#issuecomment-609056761
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli exactly.
@symphorien see `nixos/modules/services/misc/gitea.nix` as an example. Also keep in mind that we don't want to encourage the use of this option, especially for "SQL noobs" like you. Why? The `ensureDatabases` options has given you a **very** false sense of security. It isn't reproducible and if we extend the option any further there is serious potential using that option *could* end up eating your data.
