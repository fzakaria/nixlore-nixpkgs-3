From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix letsencrypt
Date: Thu, 29 Aug 2019 09:56:02 +0000
Message-ID: <60219.rc318984849@nixpkgs.nixlore.dev>
In-Reply-To: <60219.rc318973365@nixpkgs.nixlore.dev>
References: <60219@nixpkgs.nixlore.dev> <60219.rc318973365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60219#discussion_r318984849
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
> @@ -284,6 +284,16 @@
>         Squid 3 has been removed and the <option>squid</option> derivation now refers to Squid 4.
>       </para>
>     </listitem>
> +   <listitem>
> +     <para>
> +       The <option>security.acme.directory</option> option has been replaced by a read-only <literal>directory</literal> option for each certificate you define. The
> +       <option>security.acme.preDelay</option> and <option>security.acme.activationDelay</option> options have been removed. To execute a service before certificates
> +       are provisioned or renewed add a <literal>RequiredBy=acme-${cert}.service</literal> to any service.

rebased and added to the docs
