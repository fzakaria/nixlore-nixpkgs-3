From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mfi-controller: remove
Date: Thu, 07 Sep 2017 20:23:20 +0000
Message-ID: <29073.c327917305@nixpkgs.nixlore.dev>
In-Reply-To: <29073@nixpkgs.nixlore.dev>
References: <29073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29073#issuecomment-327917305
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you mean a nixos-container? I didn't think that worked anymore. It used
to be possible to have a different set of nixos modules applied to a
container, but that was reverted some months ago. Am I missing some way to
replace the entire nixpkgs in a nixos-container?

Anyway, I'm probably the only person in the world using mfi on NixOS as it
is, because that `mongodb248` package has been segfaulting since glibc was
upgraded from 2.23. I've been overriding that attr to a closure in the
store, for some time now. As you saw, the product's been completely
abandoned. All it really needs is an update to the slightly newer mongodb
API, but I'm disinclined to invest my time into decompiling java bytecode.

On Thu, Sep 7, 2017 at 12:32 PM, Jörg Thalheim <notifications@github.com>
wrote:

> I suppose, you can still use a container with the old nixos release for a
> while.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/29073#issuecomment-327900655>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAu8MbduRXL1AwjnBGcRD-WKWKgYC1g_ks5sgESxgaJpZM4PPgwH>
> .
>
