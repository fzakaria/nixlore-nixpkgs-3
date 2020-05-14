From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/manual: document use of systemd to mount filesystems
Date: Thu, 14 May 2020 15:25:37 +0000
Message-ID: <87684.rc425224511@nixpkgs.nixlore.dev>
In-Reply-To: <87684.rc424433727@nixpkgs.nixlore.dev>
References: <87684@nixpkgs.nixlore.dev> <87684.rc424433727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87684#discussion_r425224511
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/file-systems.xml b/nixos/doc/manual/configuration/file-systems.xml
> @@ -16,6 +16,12 @@
> [...]
>    };
>  </programlisting>
> +  This will create the <filename>fstab</filename> entry and a
> +  <command>systemd</command> unit file for the filesystem, as well as
> +  automatically mount it, unless <literal>"noauto"</literal> is present in
> +  <link linkend="opt-fileSystems._name__.options">options</link>.
> +  <literal>"noauto"</literal> filesystems can be mounted explicitly using
> +  <command>systemctl</command> e.g. <command>systemctl start data.mount</command>.

IIRC, if you `nix-shell` in the doc folder, there should be a makefile that should lint things.
