From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: Add 'confinement' options to systemd.services
Date: Fri, 29 Mar 2019 03:29:21 +0000
Message-ID: <57519.c477853310@nixpkgs.nixlore.dev>
In-Reply-To: <57519@nixpkgs.nixlore.dev>
References: <57519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57519#issuecomment-477853310
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp: Okay, this is getting a [bit more complicated](https://gist.github.com/aszlig/11b65f5dba569a166642f4df9c216401), because systemd doesn't seem to take the `TemporaryFilesystem` option into account, so we need to create a separate mount unit for working around this behaviour. I'd like to do this in a followup PR though (and maybe even fix this in systemd directly), because this needs a lot more tests to make sure it stays consistent with the current implementation without `DynamicUser = true`.
