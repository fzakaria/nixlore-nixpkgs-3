From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using `environment.etc."os-release".text` prepends the `etc/os-release` instead of replacing the file
Date: Mon, 20 Oct 2014 08:44:21 +0000
Message-ID: <4599.c59706342@nixpkgs.nixlore.dev>
In-Reply-To: <4599@nixpkgs.nixlore.dev>
References: <4599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4599#issuecomment-59706342
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is correct behaviour because `environment.etc.<file>.text` has type `lines`, so if there are multiple definitions they are concatenated. If you really want to replace it entirely, you can use `mkForce`.
