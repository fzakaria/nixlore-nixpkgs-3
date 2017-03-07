From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Synergy has no encryption plugin
Date: Tue, 07 Mar 2017 05:48:56 +0000
Message-ID: <16277.c284628481@nixpkgs.nixlore.dev>
In-Reply-To: <16277@nixpkgs.nixlore.dev>
References: <16277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16277#issuecomment-284628481
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What exactly happens when the synergy server enables SSL (I paid for the pro version), and the client attempts to connect with `--enable-crypto`?

I just tested it and, on the client side, it says `crypto disabled because of ns plugin not available`. And then it times out connecting to the server. On the server side, it shows:

```
[2017-03-07T16:47:23] INFO: OpenSSL 1.0.2 22 Jan 2015
[2017-03-07T16:47:38] ERROR: ssl error occurred (system call failure)
[2017-03-07T16:47:38] ERROR: eof violates ssl protocol
[2017-03-07T16:47:38] ERROR: failed to accept secure socket
[2017-03-07T16:47:38] INFO: client connection may not be secure
```

This is quite important because without SSL, everything passing between the server and client can be intercepted in synergy.
