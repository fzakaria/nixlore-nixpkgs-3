From: "blaxill" <blaxill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/firewall: Always use global firewall.allowed rules
Date: Wed, 21 Nov 2018 23:30:46 +0000
Message-ID: <50641.rc235566138@nixpkgs.nixlore.dev>
In-Reply-To: <50641.rc235562080@nixpkgs.nixlore.dev>
References: <50641@nixpkgs.nixlore.dev> <50641.rc235562080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50641#discussion_r235566138
X-GitHub-Login: blaxill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
> @@ -220,6 +220,13 @@
>       reset to the default value (<literal>false</literal>).
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +     NixOS global firewall allow options (<literal>networking.firewall.allow*</literal>)
> +     are now preserved when setting interface specific rules such as
> +     <literal>networking.firewall.interfaces.en0.allow*</literal>.

It kind of still uses a pseudo device but named `any` which allows you to overwrite individual rules by assigning to `networking.firewall.interfaces.any.allow*`. Perhaps I should rename that back if it will be less confusing?
