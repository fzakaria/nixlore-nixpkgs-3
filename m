From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rmilter: Fix a couple of bugs
Date: Sat, 18 Mar 2017 18:40:19 +0000
Message-ID: <21866.rc106788045@nixpkgs.nixlore.dev>
In-Reply-To: <21866.rc106755127@nixpkgs.nixlore.dev>
References: <21866@nixpkgs.nixlore.dev> <21866.rc106755127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21866#discussion_r106788045
X-GitHub-Login: pjones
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

For what it's worth, I don't use this feature of the package.  I add the milter stuff to postfix by hand because my needs are a bit different.
