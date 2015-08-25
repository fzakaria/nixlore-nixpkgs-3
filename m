From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Apache configuration improvements
Date: Tue, 25 Aug 2015 08:36:46 +0000
Message-ID: <9435.c134523814@nixpkgs.nixlore.dev>
In-Reply-To: <9435@nixpkgs.nixlore.dev>
References: <9435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9435#issuecomment-134523814
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I see, mod_php is threadsafe nowadays but extensions may not be... http://serverfault.com/questions/383526/how-do-i-select-which-apache-mpm-to-use

So I propose we force the event model to be prefork when mod_php is enabled?
