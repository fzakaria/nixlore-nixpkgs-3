From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffsend: init at 0.2.36
Date: Mon, 18 Mar 2019 19:05:21 +0000
Message-ID: <57776.c474058611@nixpkgs.nixlore.dev>
In-Reply-To: <57776@nixpkgs.nixlore.dev>
References: <57776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57776#issuecomment-474058611
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized `cargo-tree` didn't have a prebuilt Darwin binary when I installed it the other day. I bet this is why.

@timvisee My current assumption is the sandboxed Darwin builder is preventing access to the `/etc/ssl/` certs. It's also possible that `/etc/ssl/` has obsolete certs in it, given that the OpenSSL that Apple ships is horribly obsolete, but I don't know how to test.
