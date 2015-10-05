From: "polynomial" <polynomial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add allowedTCPPorts for opening firewall ports
Date: Mon, 05 Oct 2015 17:01:35 +0000
Message-ID: <10197.c145599262@nixpkgs.nixlore.dev>
In-Reply-To: <10197@nixpkgs.nixlore.dev>
References: <10197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10197#issuecomment-145599262
X-GitHub-Login: polynomial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't appear to. The expected behavior would be that all the ports opened in any of the expressions would be open on the node. But what we see is that the last one is the only set open (along with 22). So if we put mysql last we get 3306, 22. If we put Consul last we get 8000, 8083, ..., 22.
