From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-httpd: adopt mozilla's SSL configuration recommendation
Date: Sun, 22 Nov 2015 15:22:48 +0000
Message-ID: <10231.c158766279@nixpkgs.nixlore.dev>
In-Reply-To: <10231@nixpkgs.nixlore.dev>
References: <10231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10231#issuecomment-158766279
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz that's some impressive grinding work you did there. Glad to see I'm not alone on the libssl idea :)

I think that even if libressl is picked as a default we still want to exclude the MEDIUM ciphers for HTTPS so this PR is still valid. Having a superfluous `!MD5:!EXP` doesn't hurt IMO.
