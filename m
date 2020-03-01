From: "xavierzwirtz" <xavierzwirtz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mssql-server: init at 15.0.4003.23-3
Date: Sun, 01 Mar 2020 02:36:13 +0000
Message-ID: <80609.c593040327@nixpkgs.nixlore.dev>
In-Reply-To: <80609@nixpkgs.nixlore.dev>
References: <80609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80609#issuecomment-593040327
X-GitHub-Login: xavierzwirtz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately there are no config options to do that, it has to be done with `NIX_REDIRECT`. I did experiment with doing that, but something with the way `sqlserver` did file access made it where each file that it touched had to be created before hand.
