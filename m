From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meta issue about kernel features dependencies
Date: Mon, 28 May 2018 02:07:52 +0000
Message-ID: <41103.c392400409@nixpkgs.nixlore.dev>
In-Reply-To: <41103@nixpkgs.nixlore.dev>
References: <41103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41103#issuecomment-392400409
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is as @coretemp says. Basically I want the kernel config to depend on programs requirement rather than having to specify 

For instance, if I add the `openvswitch` program to my system, I would expect my kernel to be rebuilt with CONFIG_OPENVSWITCH without any manual intervention. Or maybe easier as a first step  have nixos-rebuild error out so that I can add it to my config.

As nixpkgs is crossplatform, I am not sure what the best API would be but the idea fits with nixos mindset imo.
