From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add autoStart option for Kafka and Zookeeper services
Date: Sun, 11 Feb 2018 07:55:15 +0000
Message-ID: <34613.c364731156@nixpkgs.nixlore.dev>
In-Reply-To: <34613@nixpkgs.nixlore.dev>
References: <34613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34613#issuecomment-364731156
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm totally okay with that, it's probably better solved somewhere else than
copying the autostart option to all services.

On Feb 10, 2018 12:18, "Jörg Thalheim" <notifications@github.com> wrote:

> I'm not in favor in adding an autoStart option to every possible service,
> we have in NixOS.
> Currently it is possible to disable auto start by using:
>
> systemd.targets.openssh.wantedBy = lib.mkOverride 50 [];
>
> I would propose to either document this method or provide a more general
> option that works for every system (global option or function).
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/34613#issuecomment-364644615>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAkGzw4u_F9nh_n0f8re_fzkIYE3HrgOks5tTXsUgaJpZM4R5FHG>
> .
>
