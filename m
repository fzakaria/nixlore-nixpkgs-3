From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager-wait-online.service is broken
Date: Mon, 15 Apr 2019 14:33:56 +0000
Message-ID: <59603.c483277145@nixpkgs.nixlore.dev>
In-Reply-To: <59603@nixpkgs.nixlore.dev>
References: <59603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59603#issuecomment-483277145
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The service was renamed to `NetworkManager.service` which is what upstream expects, but the change isn't in 19.03, we should probably backport it.

We don't modify `NetworkManager-wait-online.service` in NixOS so it looks for the standard service name (`NetworkManager`). I'm guessing this was always broken.
