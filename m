From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.nixosManual fallout
Date: Sun, 29 Mar 2020 16:52:29 +0000
Message-ID: <83651.rc399823688@nixpkgs.nixlore.dev>
In-Reply-To: <83651.rc399823569@nixpkgs.nixlore.dev>
References: <83651@nixpkgs.nixlore.dev> <83651.rc399823569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83651#discussion_r399823688
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
> @@ -757,6 +757,16 @@ auth required pam_succeed_if.so uid >= 1000 quiet
>       </warning>
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +     The option <option>services.nixosManual.showManual</option> has been removed (and the module).
> +	 You can use the <command>nixos-help</command> command instead, without security issues with the module's implementation.
> +	 This applies in particular to the installation images.

Let's also reference what the security issue was https://github.com/NixOS/nixpkgs/issues/83157. It wasn't in the PR initially, which made it look like a vanity removal. We can also mention below that the `services.rogue` worked in a similar way, which is why it had to be removed for security.
