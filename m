From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Split pinentry flavors and enable udisks2 on install media again
Date: Wed, 16 Oct 2019 23:47:06 +0000
Message-ID: <71095.rc335757474@nixpkgs.nixlore.dev>
In-Reply-To: <71095.rc335608267@nixpkgs.nixlore.dev>
References: <71095@nixpkgs.nixlore.dev> <71095.rc335608267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71095#discussion_r335757474
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
> @@ -85,7 +85,14 @@
> [...]
> +    <para>
> +      GnuPG is now built without support for a graphical passphrase entry
> +      by default. Please enable the <literal>gpg-agent</literal> user service
> +      via the NixOS option <literal>programs.gnupg.agent.enable</literal>.
> +      Note that upstream recommends using <literal>gpg-agent</literal> and
> +      will spawn a <literal>gpg-agent</literal> on the first invocation of
> +      GnuPG anyway.
> +    </para>

It's not really a backwards-incompatible change (so it wouldn't belong in the GnuPG paragraph, and I also wouldn't consider the minimal iso now shipping udisk a "Highlight", so no, I wouldn't add something to the release notes.
