From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add nix-store-gcs-proxy service
Date: Mon, 24 Feb 2020 21:15:31 +0000
Message-ID: <79925.c590552044@nixpkgs.nixlore.dev>
In-Reply-To: <79925@nixpkgs.nixlore.dev>
References: <79925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79925#issuecomment-590552044
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 04:57 24.02.20, Mark Karpov wrote:
> Is there anything else I should adjust to get this merged?

Yes, the test still needs some action. It currently starts the qemu
process and then just terminates. There is nothing it tests besides eval
of the module and for that it rather expensive.

I commented on the test and @zimbatm responded.

See: https://github.com/NixOS/nixpkgs/pull/79925/files#r382643815
