From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Disable nscd caching
Date: Thu, 06 Dec 2018 15:55:14 +0000
Message-ID: <50316.rc239506852@nixpkgs.nixlore.dev>
In-Reply-To: <50316.patch.ef6ed03e2f7e@nixpkgs.nixlore.dev>
References: <50316@nixpkgs.nixlore.dev> <50316.patch.ef6ed03e2f7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50316#discussion_r239506852
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
> @@ -245,6 +245,66 @@
> [...]
> +   <para>
> +     The <literal>nscd</literal> now disables all caching of
> +     <literal>passwd</literal> and <literal>group</literal> databases by
> +     default. This was interferring with the correct functioning of the
> +     <literal>libnss_systemd.so</literal> module which is used by
> +     <literal>systemd</literal> to manage uids and usernames in the presence
> +     of <literal>DynamicUser=</literal> in systemd services.
> +     The was already the default behaviour in presence of

```suggestion
     This was already the default behaviour in presence of
```
