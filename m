From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fix services that have TimeoutStartSec=0
Date: Fri, 23 Nov 2018 03:33:23 +0000
Message-ID: <49700.c441150193@nixpkgs.nixlore.dev>
In-Reply-To: <49700@nixpkgs.nixlore.dev>
References: <49700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49700#issuecomment-441150193
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previous versions of systemd used `0` to disable the timeout logic.

Ref: https://github.com/systemd/systemd/blob/4f7dc24f8bbb3c312a46dc8d8f25658d02d47bfe/NEWS#L2798

The correct new value is `infinity`
