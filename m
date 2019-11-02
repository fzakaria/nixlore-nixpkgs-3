From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: default `environment.homeBinInPath` to false
Date: Sat, 02 Nov 2019 22:09:40 +0000
Message-ID: <72584.rc341827598@nixpkgs.nixlore.dev>
In-Reply-To: <72584.patch.a06529b7adbf@nixpkgs.nixlore.dev>
References: <72584@nixpkgs.nixlore.dev> <72584.patch.a06529b7adbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72584#discussion_r341827598
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
> @@ -125,6 +125,12 @@
>        <link linkend="opt-networking.interfaces">networking.interfaces.&lt;name&gt;.…</link> options.
>      </para>
>     </listitem>
> +   <listitem>
> +     <para>
> +       The option <literal>environment.homeBinInPath</literal> has been introduced and defaulted to <literal>false</literal>.

So the change in 20.03 is that `~/bin` will no longer be in path, it's important to users that did rely on this to know to enable this option. Can our release note explain this?
