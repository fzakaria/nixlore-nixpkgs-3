From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: make desktopManager.default work
Date: Thu, 14 Nov 2019 22:21:11 +0000
Message-ID: <73378.rc346576796@nixpkgs.nixlore.dev>
In-Reply-To: <73378.patch.d8b50bfe4700@nixpkgs.nixlore.dev>
References: <73378@nixpkgs.nixlore.dev> <73378.patch.d8b50bfe4700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73378#discussion_r346576796
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/set-session.py b/nixos/modules/services/x11/display-managers/set-session.py
> @@ -0,0 +1,88 @@
> [...]
> +    session_file = get_session_file(session)
> +
> +    user_manager = AccountsService.UserManager.get_default()
> +    users = user_manager.list_users()
> +
> +    for user in users:
> +        if user.is_system_account():
> +            break

Should not we continue to a next user?
