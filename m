From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-container: Use new configuration & state directories
Date: Wed, 09 Sep 2020 17:35:42 +0000
Message-ID: <87268.rc485798687@nixpkgs.nixlore.dev>
In-Reply-To: <87268.r485250963@nixpkgs.nixlore.dev>
References: <87268@nixpkgs.nixlore.dev> <87268.r485250963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87268#discussion_r485798687
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -304,6 +304,20 @@ GRANT ALL PRIVILEGES ON *.* TO 'mysql'@'localhost' WITH GRANT OPTION;
> [...]
> +
> +   <listitem>
> +    <para>
> +      The configuration and state directories used by <literal>nixos-containers</literal>
> +      have been moved from <literal>/etc/containers</literal> and <literal>/var/lib/containers</literal>
> +      to <literal>/etc/nixos-containers</literal> and <literal>/var/lib/nixos-containers</literal>.
> +
> +      If you are bumping <option>system.stateVersion</option> to 20.09 you are responsible for migrating these directories yourself.

`<xref linkend="opt-system.stateVersion" />` is better here since a user can directly navigate to the option's documentation in the rendered releasenotes :)
