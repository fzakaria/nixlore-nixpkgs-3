From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/httpd: module cleanup
Date: Sat, 20 Jul 2019 01:36:40 +0000
Message-ID: <64151.rc305562627@nixpkgs.nixlore.dev>
In-Reply-To: <64151.patch.9b970d07f384@nixpkgs.nixlore.dev>
References: <64151@nixpkgs.nixlore.dev> <64151.patch.9b970d07f384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64151#discussion_r305562627
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
> @@ -149,9 +149,18 @@
>     </listitem>
>     <listitem>
>      <para>
> -     Several of the apache subservices have been replaced with full NixOS
> -     modules including LimeSurvey, WordPress, and Zabbix.
> -     These modules can be enabled using the <option>services.limesurvey.enable</option>,
> +     The apache service no longer attempts to start the postgresql service.

s/apache/httpd/

+ a comment about how to make it depend upon postgresql again?
