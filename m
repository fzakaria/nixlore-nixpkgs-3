From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: Improve documentation
Date: Tue, 31 Mar 2020 09:48:54 +0000
Message-ID: <83529.rc400782235@nixpkgs.nixlore.dev>
In-Reply-To: <83529.patch.c027937d9aae@nixpkgs.nixlore.dev>
References: <83529@nixpkgs.nixlore.dev> <83529.patch.c027937d9aae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83529#discussion_r400782235
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.xml b/nixos/modules/services/backup/borgbackup.xml
> @@ -0,0 +1,209 @@
> [...]
> +  <para>
> +    It is available as a flatpak package. See more unter <link
> +      xlink:href="https://vorta.borgbase.com/">https://vorta.borgbase.com
> +      </link>. An installation
> +    test as of end of March 20 failed with the error
> +<programlisting>
> +Error: Error deploying: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown:
> +The name org.freedesktop.Accounts was not provided by any .service files</programlisting>

Untested but does enabling the following helps: `services.accounts-daemon.enable = true;` ?
