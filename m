From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modemmanager: 1.7.990 -> 1.10.0
Date: Fri, 15 Mar 2019 14:26:23 +0000
Message-ID: <57689.rc266003435@nixpkgs.nixlore.dev>
In-Reply-To: <57689.patch.cb962e829cc9@nixpkgs.nixlore.dev>
References: <57689@nixpkgs.nixlore.dev> <57689.patch.cb962e829cc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57689#discussion_r266003435
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/modem-manager/default.nix b/pkgs/tools/networking/modem-manager/default.nix
> @@ -1,56 +1,48 @@
> [...]
> +  preCheck = ''
> +    export G_TEST_DBUS_DAEMON="${dbus.daemon}/bin/dbus-daemon"
> +  '';
> +
> +  doCheck = true;
>  
>    preInstall = ''
>      mkdir -p $out/etc/systemd/system

Do we still need this?
