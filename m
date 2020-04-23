From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nginx: use sandboxing mode
Date: Thu, 23 Apr 2020 11:04:12 +0000
Message-ID: <85567.rc413722180@nixpkgs.nixlore.dev>
In-Reply-To: <85567.rc411473994@nixpkgs.nixlore.dev>
References: <85567@nixpkgs.nixlore.dev> <85567.rc411473994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85567#discussion_r413722180
X-GitHub-Login: Izorkin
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

> Also, when doing so, pleas see if we can fix the underlying issue `nix-skip-check-logs-path.patch` is trying to workaround.

Variant - build without sandbox.
