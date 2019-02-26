From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-fhs-userenv: change to using bubblewrap over chrootenv
Date: Tue, 26 Feb 2019 17:56:25 +0000
Message-ID: <55973.rc260411794@nixpkgs.nixlore.dev>
In-Reply-To: <55973@nixpkgs.nixlore.dev>
References: <55973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55973#discussion_r260411794
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/fhs-environments.xml b/doc/functions/fhs-environments.xml
> @@ -50,6 +50,58 @@
> [...]
> +  </varlistentry>
> +  <varlistentry>
> +    <term>
> +      <literal>chdir</literal>
> +    </term>
> +    <listitem>
> +      <para>
> +        Set to <literal>"$(pwd)"</literal> by default, this option determines

This seems to be orthogonal to FHS emulation (and can be/is implemented in wrappers).
