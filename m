From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] maintainers/scripts/update.nix: Add support for auto-commiting changes
Date: Fri, 12 Apr 2019 19:38:36 +0000
Message-ID: <59372.rc275038907@nixpkgs.nixlore.dev>
In-Reply-To: <59372@nixpkgs.nixlore.dev>
References: <59372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59372#discussion_r275038907
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv.xml b/doc/stdenv.xml
> @@ -709,14 +709,50 @@ passthru.updateScript = writeScript "update-zoom-us" ''
> [...]
> +      <title>Supported features</title>
> +      <varlistentry>
> +       <term>
> +        <varname>commit</varname>
> +       </term>
> +       <listitem>
> +        <para>
> +         The update script will print a JSON list containing an containing an object for each updated attribute whenever it exits with <literal>0</literal> return status. Empty list can be returned when the script did not update any files: for example, when the attrite is already latest version. The required keys can be seen below:

```suggestion
         The update script will print a JSON list containing an object for each updated attribute whenever it exits with <literal>0</literal> return status. Empty list can be returned when the script did not update any files: for example, when the attribute is already the latest version. The required keys can be seen below:
```
