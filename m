From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] elasticsearch: use 6.x as default version, remove unsupported releases
Date: Fri, 03 Aug 2018 14:09:55 +0000
Message-ID: <44389.rc207556594@nixpkgs.nixlore.dev>
In-Reply-To: <44389.patch.3f889f30bee9@nixpkgs.nixlore.dev>
References: <44389@nixpkgs.nixlore.dev> <44389.patch.3f889f30bee9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44389#discussion_r207556594
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1809.xml b/nixos/doc/manual/release-notes/rl-1809.xml
> @@ -154,6 +154,39 @@ $ nix-instantiate -E '(import &lt;nixpkgsunstable&gt; {}).gitFull'
> [...]
> +    </para>
> +    <para>
> +     The ELK-6.3 stack now comes with
> +     <link xlink:href="https://www.elastic.co/products/x-pack/open">X-Pack by default</link>.
> +     Since X-Pack is licensed under the
> +     <link xlink:href="https://github.com/elastic/elasticsearch/blob/master/licenses/ELASTIC-LICENSE.txt">Elastic License</link>
> +     the ELK packages now have an unfree license. To use them you need to specify
> +     <literal>allowUnfree = true;</literal> in your nixpkgs configuration.

Did you mean?

```
nixpkgs.config.allowUnfree = true;
```
