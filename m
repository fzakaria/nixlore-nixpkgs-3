From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rmilter: Fix a couple of bugs
Date: Fri, 17 Mar 2017 22:10:43 +0000
Message-ID: <21866.rc106755127@nixpkgs.nixlore.dev>
In-Reply-To: <21866.patch.00239ce8e9ba@nixpkgs.nixlore.dev>
References: <21866@nixpkgs.nixlore.dev> <21866.patch.00239ce8e9ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21866#discussion_r106755127
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/rmilter.nix b/nixos/modules/services/mail/rmilter.nix
> @@ -157,13 +176,9 @@ in
> [...]
>            default = ''
> -smtpd_milters = ${head allSockets}
> -# or for TCP socket
> -# # smtpd_milters = inet:localhost:9900
> -milter_protocol = 6
> -milter_mail_macros = i {mail_addr} {client_addr} {client_name} {auth_authen}
> -# skip mail without checks if milter will die
> -milter_default_action = accept

One more thing: I removed `milter_default_action` here because it would get appended last in my `main.cf` so I couldn't overwrite it anymore. This should be set in `services.postfix.extraConfig` manually if required IMHO. The postfix default is `tempfail` which should be fine.
