From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add options for enabling libvirtd TLS and certificates in nixos
Date: Sun, 06 Apr 2014 21:07:44 +0000
Message-ID: <2092.c39680813@nixpkgs.nixlore.dev>
In-Reply-To: <2092@nixpkgs.nixlore.dev>
References: <2092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2092#issuecomment-39680813
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker: I just want to be a bit careful when introducing new NixOS options. How careful we should be depends on how important we feel it is to not break existing configs (if we need to rewrite shortly after the merge).

Ok, I'll try doing an early review here.

@chrisfarms:

The first thing I reacted to in this pull was the "listen" option, which the documentation says activates "listen_tls" option in libvirtd. Would "listenTls" be a better name? Also, "listen_tls" was only mentioned in the documentation string, shouldn't it also be seen in the implementation? I'm confused.

There seems to be dependencies between the options (according to the docstrings). Using assertions to catch config errors would be nice. See https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/monitoring/apcupsd.nix#L131-138 for example.

The new options lack type info (e.g. `type = types.str`). Hm, I see all existing options lack type info too, so I guess that shouldn't be a blocker for merge (easily fixed later).

I'm wondering whether these config options are really needed or if using extraConfig and a new extraCmdArgs option would solve it. Seeing all these new options in "man configuration.nix" I may think that I have to configure them all, and it just makes configuring more complex for the average user (like me).

I think providing specific NixOS options for services scale up only to a certain point, and after that we have should use extraConfig. But I don't know where to draw the line for libvirtd...

About the private keys, is it ok that they end up in the world-readable nix store (like they do now)?

About forking, I guess it's like that because traditionally, when a daemon process forks, it means it has aquired all resources and is ready for work. Forking is a "signal" to systemd that the services has properly started. If the service type is "simple" (non-forking), systemd doesn't know when the service is ready and assumes it is _immediately_ ready (which is probably wrong).

Hm, looking at postStart... maybe it is like that because libvirtd forks before it is actually ready to process incoming connections? That's an upstream bug IMHO.
