From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] acme-dns: init at 0.8
Date: Mon, 25 May 2020 01:14:45 +0000
Message-ID: <83474.c633331475@nixpkgs.nixlore.dev>
In-Reply-To: <83474@nixpkgs.nixlore.dev>
References: <83474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83474#issuecomment-633331475
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed a dangling reference to `acmeDnsRegisterService` in a comment and changed the description of the `acme-dns-*` services to `"Ensure acme-dns Credentials for ${cert}"` (as opposed to "Register ..."), since it's really doing "check if present and register if not"; ideas for better descriptions welcome, this is just the first thing I could think of that wasn't misleading.

@ofborg test acme acme-dns
