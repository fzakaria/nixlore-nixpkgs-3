From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME module does not request certificate afte rebuild
Date: Wed, 26 Feb 2020 00:49:01 +0000
Message-ID: <81069.c591173507@nixpkgs.nixlore.dev>
In-Reply-To: <81069@nixpkgs.nixlore.dev>
References: <81069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81069#issuecomment-591173507
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt presumably you have a service which requires this certificate. You should make that service require your certificate service. Both `nginx` and `httpd` services do this with their `enableACME` options and could demonstrate for you how to do this. If any part of what I said isn't clear, or any part of the code please do not hesitate to ask for details.
