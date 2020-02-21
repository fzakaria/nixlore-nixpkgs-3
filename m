From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: made phantomjs2 optional
Date: Fri, 21 Feb 2020 18:38:15 +0000
Message-ID: <80666.rc382741483@nixpkgs.nixlore.dev>
In-Reply-To: <80666.patch.9f0014b6f209@nixpkgs.nixlore.dev>
References: <80666@nixpkgs.nixlore.dev> <80666.patch.9f0014b6f209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80666#discussion_r382741483
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -59,7 +59,15 @@
> 
>    <itemizedlist>
>     <listitem>
> -    <para />
> +    <para>
> +        Grafana is now built without support for phantomjs by default. Phantomjs support has been deprecated in grafana <link>https://grafana.com/docs/grafana/latest/guides/whats-new-in-v6-4/</link> and the <literal>phantomjs</literal> project is currently unmaintained.
> +        It can still be enabled by providing <literal>phantomJsSupport = true</literal> to the package instanciation.
> +        For example in nixos: <literal>

Please use `programlisting` here. An example can be found here: https://github.com/NixOS/nixpkgs/blob/release-19.09/doc/release-notes.xml#L147

Additionally, the manual build is failing for me. Can you please take a look at the issue? :)
