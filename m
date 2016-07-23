From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: Verify that configuration is syntactically correct
Date: Sat, 23 Jul 2016 19:47:07 +0000
Message-ID: <17208.c234736556@nixpkgs.nixlore.dev>
In-Reply-To: <17208@nixpkgs.nixlore.dev>
References: <17208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17208#issuecomment-234736556
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The implementation just verifies nginx sends a "syntax is ok" message. I have observed that this message is always sent (assuming syntax is OK), even if nginx fails to load the SSL files 'n stuff. I'm not 100% sure that it is always the I do not know what happens in case of missing `includes` though.

I'll admit this is a fairly bandaid solution though. I wish `nginx -t` had a syntax-only mode :(.
