From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lib/debug.nix overhaul
Date: Mon, 09 Apr 2018 13:09:22 +0000
Message-ID: <38368.rc180088086@nixpkgs.nixlore.dev>
In-Reply-To: <38368.rc180015028@nixpkgs.nixlore.dev>
References: <38368@nixpkgs.nixlore.dev> <38368.rc180015028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38368#discussion_r180088086
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions.xml b/doc/functions.xml
> @@ -294,6 +294,22 @@ merge:"diff3"
> 
>  </section>
> 
> +<section xml:id="sec-debug">
> +  <title>Debugging Nix Expressions</title>
> +
> +  <para>Nix is a unityped, dynamic language, this means every value can

`[]` and `{}` are of different types. The fact that those are checked at eval time (which, FWIW, can be seen as compile time with respect to the underlying `.drv` outputs...) doesn't make them not typed!
