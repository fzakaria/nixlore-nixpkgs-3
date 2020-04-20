From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nginx: use sandboxing mode
Date: Mon, 20 Apr 2020 15:32:50 +0000
Message-ID: <85567.rc411475608@nixpkgs.nixlore.dev>
In-Reply-To: <85567.rc411473994@nixpkgs.nixlore.dev>
References: <85567@nixpkgs.nixlore.dev> <85567.rc411473994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85567#discussion_r411475608
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -212,7 +212,20 @@ environment.systemPackages = [
>         Be aware that backwards state migrations are not supported by Deluge.
>       </para>
>     </listitem>
> -
> +   <listitem>
> +     <para>
> +       Now nginx web server started in sandbox mode. By default, recording is
> +       allowed in <literal>/var/spool/nginx</literal>. To allow writing to other folders,

Also, this is not `/var/spool/nginx`, but whatever `cfg.stateDir` is currently pointing to.

IIRC, we wanted to move this to `/var/lib/nginx` at some point of time.
