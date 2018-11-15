From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/switch-to-configuration: restart changed socket units
Date: Thu, 15 Nov 2018 16:16:49 +0000
Message-ID: <50340.rc233910024@nixpkgs.nixlore.dev>
In-Reply-To: <50340.rc233804595@nixpkgs.nixlore.dev>
References: <50340@nixpkgs.nixlore.dev> <50340.rc233804595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50340#discussion_r233910024
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
> @@ -220,6 +220,18 @@
> [...]
> +        configure the owner, group and mode of a unix socket. The service
> +        won't be started as <literal>root</literal> anymore by default and the option
> +        <literal>services.fcgiwrap.socketType</literal> was removed because
> +        <literal>services.fcgiwrap.socketAddress</literal> now takes
> +        addresses as defined in
> +        <citerefentry><refentrytitle>systemd.socket</refentrytitle><manvolnum>5</manvolnum></citerefentry>.
> +      </para>
> +    </listitem>

Hmm, yeah. you're right. Adding socking restart support is kind of a bugfix though. I'll add a paragraph.
