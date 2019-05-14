From: "jbboehr" <jbboehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: consul: cluster encryption key ends up in world-readable /nix/store
Date: Tue, 14 May 2019 07:26:08 +0000
Message-ID: <54334.c492112013@nixpkgs.nixlore.dev>
In-Reply-To: <54334@nixpkgs.nixlore.dev>
References: <54334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54334#issuecomment-492112013
X-GitHub-Login: jbboehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might be better off using `services.consul.extraConfigFiles`. AFAICT from looking at the service module, it can be used at the same time as `services.consul.extraConfig`
