From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: document WPA2 enterprise configuration when declaratively configuring wifi networks
Date: Mon, 15 Oct 2018 19:47:30 +0000
Message-ID: <48476.rc225293386@nixpkgs.nixlore.dev>
In-Reply-To: <48476.patch.e0b86ef96e1e@nixpkgs.nixlore.dev>
References: <48476@nixpkgs.nixlore.dev> <48476.patch.e0b86ef96e1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48476#discussion_r225293386
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/wireless.xml b/nixos/doc/manual/configuration/wireless.xml
> @@ -32,6 +32,33 @@
> [...]
> +}
> +</programlisting>
> +  <emphasis>Note: please keep in mind that the configuration file will be written to a store path
> +  which is world-readable!</emphasis>
> +
> +  To avoid leaking your cleartext-password, <literal>wpa_supplicant.conf</literal> allows to
> +  specify a hashed password using a configuration like this: <literal>password=hash:{your-hashed-password}</literal>.
> +  Such a password can be a an NTLM password which can be generated with the following command:

There is an `an` too much:

```diff
- Such a password can be a an NTLM password which can be generated with the following command: 
+ Such a password can be a NTLM password which can be generated with the following command: 
```
