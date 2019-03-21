From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: always test the generated configuration
Date: Thu, 21 Mar 2019 12:09:57 +0000
Message-ID: <58033.c475204949@nixpkgs.nixlore.dev>
In-Reply-To: <58033@nixpkgs.nixlore.dev>
References: <58033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58033#issuecomment-475204949
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm Currently apache is run as the root user so it can read ssl files which are root readable only which poses a problem for this PR (ie. files which won't be accessible when this apachectl command is run). Further to that the apache config file potentially depend on files/folders/users which don't exist yet (for example, your nixops server likely won't have a wwwrun user).

Very unfortunately I don't have any constructive ideas for this PR yet. I would love to see this problem solved, though.
