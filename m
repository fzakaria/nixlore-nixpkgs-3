From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Firewall should automatically allow ports for enabled services.
Date: Thu, 13 Oct 2016 05:02:33 +0000
Message-ID: <19504.c253415076@nixpkgs.nixlore.dev>
In-Reply-To: <19504@nixpkgs.nixlore.dev>
References: <19504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19504#issuecomment-253415076
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not a special behavior, it's up to the service to configure the firewall. The options already exists: adding the listen port to `networking.firewall.allowed{UDP,TCP}Ports` will do. It just that not so many services are doing this.
