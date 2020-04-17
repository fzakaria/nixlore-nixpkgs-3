From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] linux_*_hardened: use linux-hardened patch set
Date: Fri, 17 Apr 2020 14:13:58 +0000
Message-ID: <84522.rc410251144@nixpkgs.nixlore.dev>
In-Reply-To: <84522.rc410025282@nixpkgs.nixlore.dev>
References: <84522@nixpkgs.nixlore.dev> <84522.rc410025282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84522#discussion_r410251144
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/hardened.nix b/nixos/modules/profiles/hardened.nix
> @@ -7,7 +7,7 @@ with lib;
>  
>  {
>    meta = {
> -    maintainers = [ maintainers.joachifm ];
> +    maintainers = [ maintainers.joachifm maintainers.emily ];

Agreed; not sure it belongs in this PR which is entirely kernel changes and already huge, though, as Firefox is broken with a custom allocator set regardless of what kernel you use. I think the correct solution to make Firefox work is to implement a library with [replace-malloc hooks](https://searchfox.org/mozilla-central/rev/567b68b8ff4b6d607ba34a6f1926873d21a7b4d7/memory/build/replace_malloc.h); I've been idly planning to do that since the scudo change got merged but I'd be very happy for someone to preempt me! It'd also be nice to have support for setting up Firefox's setuid sandbox like Chromium's if we're disabling unprivileged userns.

FWIW, from playing around with things I think the `"graphene-hardened"` allocator might have better compatibility for some programs than scudo (though it's a mixed bag – right now it flags up what looks like memory unsafety in `nix(1)`!), and it's what I was planning on targetting with the replace-malloc library, but ultimately I suspect that we're going to want a way to specifically exempt packages from the hardened allocator. With the current implementation that involves mount namespaces so you can hide `/etc/ld-nix.so.preload`, which combined with the userns defaults means that the wrappers to do it will need to be setuid root :(

Maybe we could patch the dynamic loader to ignore the preload file if there's a special marker in the ELF file or something.
