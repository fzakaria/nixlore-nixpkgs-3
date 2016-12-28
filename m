From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add overlays mechanism to Nixpkgs.
Date: Wed, 28 Dec 2016 14:09:01 +0000
Message-ID: <21243.rc94036229@nixpkgs.nixlore.dev>
In-Reply-To: <21243.patch.97e75f258783@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev> <21243.patch.97e75f258783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243#discussion_r94036229
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1703.xml b/nixos/doc/manual/release-notes/rl-1703.xml
> @@ -88,6 +90,12 @@ following incompatible changes:</para>
>       <literal>networking.timeServers</literal>.
>     </para>
>    </listitem>
> +
> +  <listitem>
> +    <para><literal>pkgs.overridePackages</literal> function no longer exists.
> +     Instead import Nixpkgs a second time using <literal>import pkgs.path {
> +    overlays = [ <replaceable>...</replaceable> ]; }</literal>.</para>

This is not clear what `pkgs` is and what would be the contents of `overlays`. It's better to point to overlays section in the manual.
