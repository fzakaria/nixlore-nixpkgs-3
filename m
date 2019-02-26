From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-fhs-userenv: change to using bubblewrap over chrootenv
Date: Tue, 26 Feb 2019 17:52:00 +0000
Message-ID: <55973.rc260409930@nixpkgs.nixlore.dev>
In-Reply-To: <55973.r208111690@nixpkgs.nixlore.dev>
References: <55973@nixpkgs.nixlore.dev> <55973.r208111690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55973#discussion_r260409930
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/fhs-environments.xml b/doc/functions/fhs-environments.xml
> @@ -50,6 +50,58 @@
>      </para>
>     </listitem>
>    </varlistentry>
> +  <varlistentry>
> +    <term>
> +      <literal>automount</literal>

I don't think this should be an option, not for `buildFHSUserEnv`, that is: it should really be the only behavior, because isolation is not the goal (FHS compat is).

Later, we can get to sandboxing of individual derivations, XDG portals, etc. That said, it will certainly require a complete redesign of `buildFHSUserEnv` and will have to be carefully thought out.
