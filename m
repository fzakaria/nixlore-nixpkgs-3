From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python lxml fails to build: ZIP does not support timestamps before 1980
Date: Fri, 27 Sep 2019 14:10:49 +0000
Message-ID: <69374.c535955842@nixpkgs.nixlore.dev>
In-Reply-To: <69374@nixpkgs.nixlore.dev>
References: <69374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69374#issuecomment-535955842
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bingo! It was happening because I had `#sandbox=relaxed` in my /etc/nix/nix.conf. Yes, commented-out.
