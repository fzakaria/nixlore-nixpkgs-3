From: "ArdaXi" <ArdaXi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/awstats: refactor module
Date: Wed, 25 Dec 2019 09:24:12 +0000
Message-ID: <73959.c568873004@nixpkgs.nixlore.dev>
In-Reply-To: <73959@nixpkgs.nixlore.dev>
References: <73959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73959#issuecomment-568873004
X-GitHub-Login: ArdaXi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't quite figured out why this happens yet but this change seems to have broken builds of the manual for me:
```
<3>
<3>manual-combined.xml:74241: element link: validity error : IDREF attribute linkend references an unknown ID "opt-services.httpd"
<3> 74237     <listitem>
<3> 74238      <para>
<3> 74239       The <link linkend="opt-services.awstats">awstats</link> module has been rewritten
<3> 74240       to serve stats via static html pages, updated on a timer, over <link linkend="opt-services.nginx.virtualHosts">nginx</link>,
<3> 74241       instead of dynamic cgi pages over <link linkend="opt-services.httpd">apache</link>.
<3> 74242      </para>
<3> 74243      <para>
<3>
<3>manual-combined.xml:74239: element link: validity error : IDREF attribute linkend references an unknown ID "opt-services.awstats"
<3> 74235      </itemizedlist>
<3> 74236     </listitem>
<3> 74237     <listitem>
<3> 74238      <para>
<3> 74239       The <link linkend="opt-services.awstats">awstats</link> module has been rewritten
<3> 74240       to serve stats via static html pages, updated on a timer, over <link linkend="opt-services.nginx.virtualHosts">nginx</link>,
<3> 74241       instead of dynamic cgi pages over <link linkend="opt-services.httpd">apache</link>.
<3>
<3>manual-combined.xml:74245: element link: validity error : IDREF attribute linkend references an unknown ID "opt-services.awstats"
<3> 74241       instead of dynamic cgi pages over <link linkend="opt-services.httpd">apache</link>.
<3> 74242      </para>
<3> 74243      <para>
<3> 74244       Minor changes will be required to migrate existing configurations. Details of the
<3> 74245       required changes can seen by looking through the <link linkend="opt-services.awstats">awstats</link>
<3> 74246       module.
<3> 74247      </para>
<3>
<3>manual-combined.xml fails to validate
<3>builder for '/nix/store/cz0hj40312p7ajf88ii2hvc5p1kmgfz1-nixos-manual-combined.drv' failed with exit code 3
```
I can dig into this more after the holidays, but I wanted to put this here so I know where to look and in case someone else can already see what's happening.
