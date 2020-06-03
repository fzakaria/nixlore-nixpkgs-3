From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acl2: build standard library as well
Date: Wed, 03 Jun 2020 07:55:18 +0000
Message-ID: <85903.c638028177@nixpkgs.nixlore.dev>
In-Reply-To: <85903@nixpkgs.nixlore.dev>
References: <85903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85903#issuecomment-638028177
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why ofBorg isn't able to evaluate `acl2-minimal` on AArch64; the error in [the logs](https://logs.nix.ci/?key=nixos/nixpkgs.85903&attempt_id=7f85bf66-2a87-475a-9e95-473612d06a5f) indicates that it tried to build the `glucose` attribute of the package, but why did it? `glucose` is not added to `buildInputs` unless `certifyBooks` is `true`, which in `acl2-minimal` it is not. So shouldn't laziness prevent the `glucose` attribute from being instantiated...?
