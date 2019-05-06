From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/networking/wg-quick Add wg-quick options support
Date: Mon, 06 May 2019 12:12:04 +0000
Message-ID: <53043.c489598509@nixpkgs.nixlore.dev>
In-Reply-To: <53043@nixpkgs.nixlore.dev>
References: <53043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53043#issuecomment-489598509
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe just mention in the module that whatever port one specifies should be opened for a server-like peer.

Yes that's the usual approach for modules that needs some firewall rules : description should explain it has to be configured by the user. Then it's left to the user to open the right port on the right interfaces (or all interfaces) according to his own setup.

> * `assertions` to ensure that it's set in the cases where we know that it's needed?

That could be an extra precaution.
