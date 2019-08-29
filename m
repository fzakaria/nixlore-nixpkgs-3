From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix letsencrypt
Date: Thu, 29 Aug 2019 13:36:54 +0000
Message-ID: <60219.rc319074061@nixpkgs.nixlore.dev>
In-Reply-To: <60219.patch.4321c0fe02b5@nixpkgs.nixlore.dev>
References: <60219@nixpkgs.nixlore.dev> <60219.patch.4321c0fe02b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60219#discussion_r319074061
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
> @@ -318,7 +318,28 @@
> [...]
> +       are provisioned or renewed add a <literal>RequiredBy=acme-${cert}.service</literal> to any service.
> +     </para>
> +     <para>
> +       Furthermore, the acme module will not automatically add a dependency on <literal>lighttpd.service</literal> anymore. If you are using certficates provided by letsencrypt
> +       for lighttpd, then you should depend on the certificate service <literal>acme-${cert}.service></literal> manually.
> +     </para>
> +     <para>
> +       For nginx, the dependencies are still automatically managed when <option>services.nginx.virtualhosts.&lt;name&gt;.enableACME</option>       is enabled just like before. What changed is that nginx now directly depends on the specific certificates that it needs,

```suggestion
       For nginx, the dependencies are still automatically managed when <option>services.nginx.virtualhosts.&lt;name&gt;.enableACME</option> is enabled just like before. What changed is that nginx now directly depends on the specific certificates that it needs,
```
many whitespaces
