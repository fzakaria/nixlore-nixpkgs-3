From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: provide nss modules globally instead of hacking them with nscd
Date: Tue, 08 Dec 2020 14:36:00 +0000
Message-ID: <55276.c740656839@nixpkgs.nixlore.dev>
In-Reply-To: <55276@nixpkgs.nixlore.dev>
References: <55276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55276#issuecomment-740656839
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's give this some more thought and experimentation.

Maybe the ABI is stable enough, at to support this as a separate option when nscd is disabled.

There's valid usecases where people do not want to use nscd, for example when having a separate network namespace with a default gateway via a VPN tunnel. In the current setup, host lookups are done through nscd in the main network namespace, possibly leaking DNS lookups.
