From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: default `environment.homeBinInPath` to false
Date: Sun, 03 Nov 2019 14:53:00 +0000
Message-ID: <72584.rc341855360@nixpkgs.nixlore.dev>
In-Reply-To: <72584.rc341827598@nixpkgs.nixlore.dev>
References: <72584@nixpkgs.nixlore.dev> <72584.rc341827598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72584#discussion_r341855360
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

Perhaps  if we just flip it around a bit. But it looks good :+1: 

```
Going forward, ~/bin/ in the users home directory will no longer be in PATH by default.
If you depend on this you should set the option environment.homeBinInPath to true.
The aforementioned option was added this release.
```
