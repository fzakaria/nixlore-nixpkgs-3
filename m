From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Disable nscd caching
Date: Wed, 05 Dec 2018 12:19:22 +0000
Message-ID: <50316.rc239042844@nixpkgs.nixlore.dev>
In-Reply-To: <50316.patch.ef6ed03e2f7e@nixpkgs.nixlore.dev>
References: <50316@nixpkgs.nixlore.dev> <50316.patch.ef6ed03e2f7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50316#discussion_r239042844
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
> @@ -245,6 +245,66 @@
> [...]
> +     <literal>passwd</literal> and <literal>group</literal> databases by
> +     default. This was interferring with the correct functioning of the
> +     <literal>libnss_systemd.so</literal> module which is used by
> +     <literal>systemd</literal> to manage uids and usernames in the presence
> +     of <literal>DynamicUser=</literal> in systemd services.
> +     The was already the default behaviour in presence of
> +     <literal>services.sssd.enable = true</literal> because nscd caching
> +     would interfere sssd in unpredictable ways as well.Because we're using nscd

```suggestion
     would interfere with `sssd` in unpredictable ways as well. Because we're using nscd
```
(from https://github.com/NixOS/nixpkgs/pull/50316#discussion_r235370732)
