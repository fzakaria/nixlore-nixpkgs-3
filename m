From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2.7: Return full path from find_library
Date: Wed, 17 Jan 2018 16:43:00 +0000
Message-ID: <33972.c358364897@nixpkgs.nixlore.dev>
In-Reply-To: <33972@nixpkgs.nixlore.dev>
References: <33972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33972#issuecomment-358364897
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I agree most cases should have a hardcoded path to the library. The point of this patch is to work for Salt, where the final Python file will both be used locally but also can be copied directly to a target system and used as part of `salt-ssh`. Since the target machine may not have Nix, we can't just hardcode the path to a Nix libcrypto.

I just used this patch to bootstrap several RPis via `salt-ssh`. #33971 will also address this in a different way if you prefer that.

I personally like to keep patches separate when possible to make it easier to update them.
