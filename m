From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] buildGoModule: building Go binaries in two phases
Date: Thu, 14 Mar 2019 17:10:00 +0000
Message-ID: <57080.rc265675006@nixpkgs.nixlore.dev>
In-Reply-To: <57080.patch.28435e47b149@nixpkgs.nixlore.dev>
References: <57080@nixpkgs.nixlore.dev> <57080.patch.28435e47b149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57080#discussion_r265675006
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.xml b/doc/languages-frameworks/go.xml
> @@ -3,12 +3,107 @@
> [...]
> +    </listitem>
> +   </itemizedlist>
> +  </para>
> +
> +  <example xml:id='ex-buildGoModule'>
> +   <title>buildGoModule</title>
> +<programlisting>
> +pet = buildGoModule rec {

By default buildGoPackage was a split output, $bin contains the executables and $out contained the source. Since we did not had a use-case, source from $out was dropped.
Since then $out is empty for many packages. I wonder if for `buildGoModule` we just not start using multiple outputs, since we don't really need them.
