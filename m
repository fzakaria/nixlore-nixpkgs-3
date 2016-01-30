From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme: nginx is required to serve challenge, but does not start without certs
Date: Sat, 30 Jan 2016 21:46:55 +0000
Message-ID: <12655.c177313460@nixpkgs.nixlore.dev>
In-Reply-To: <12655@nixpkgs.nixlore.dev>
References: <12655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12655#issuecomment-177313460
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also use `system.activationScripts` to fetch certificates before reloading the dependent services like the webserver, where we the chicken-egg problem is the biggest problem. However, you still need to have a webserver running and configured with a default vhost for serving the acme challenges.

I will try to fix this soonish.
