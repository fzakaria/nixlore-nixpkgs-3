From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: update documentation
Date: Thu, 30 Apr 2020 10:02:55 +0000
Message-ID: <86347.rc417897594@nixpkgs.nixlore.dev>
In-Reply-To: <86347.patch.c9f6e5f161f6@nixpkgs.nixlore.dev>
References: <86347@nixpkgs.nixlore.dev> <86347.patch.c9f6e5f161f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86347#discussion_r417897594
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.xml b/nixos/modules/security/acme.xml
> @@ -10,88 +10,238 @@
> [...]
> +EOF
> +chmod 400 /var/secrets/certs.secret
> +</programlisting>
> +
> +  <para>
> +   Now you're all set to generate certs! You should monitor the first invokation
> +   by running <literal>systemctl start acme-example.com.service &amp;
> +   journalctl -fu acme-example.com.service</literal> and watching for errors.

```suggestion
   journalctl -fu acme-example.com.service</literal> and watching for its log output.
```
That's a bit pessimistic :-D
