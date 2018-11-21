From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/firewall: Always use global firewall.allowed rules
Date: Wed, 21 Nov 2018 23:03:50 +0000
Message-ID: <50641.rc235562080@nixpkgs.nixlore.dev>
In-Reply-To: <50641.patch.308ab4ea25f7@nixpkgs.nixlore.dev>
References: <50641@nixpkgs.nixlore.dev> <50641.patch.308ab4ea25f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50641#discussion_r235562080
X-GitHub-Login: Mic92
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

```suggestion
     <literal>networking.firewall.interfaces.en0.allow*</literal>.
     The pseudo device <literal>networking.firewall.interfaces.default</literal> was removed
     in the process.
```
