From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Nixpkgs documentation additions for 19.03
Date: Sun, 27 Jan 2019 07:24:55 +0000
Message-ID: <54659.rc251223887@nixpkgs.nixlore.dev>
In-Reply-To: <54659.patch.d7b62cb601b4@nixpkgs.nixlore.dev>
References: <54659@nixpkgs.nixlore.dev> <54659.patch.d7b62cb601b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54659#discussion_r251223887
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/fetchers.xml b/doc/functions/fetchers.xml
> @@ -0,0 +1,198 @@
> [...]
> +   <function>fetchzip</function> can only be used with archives.
> +   Despite the name, <function>fetchzip</function> is not limited to
> +   .zip files and can also be used with any tarball.
> + </para>
> +
> + <para>
> +   <function>fetchpatch</function> works very similarly to
> +   <function>fetchurl</function> with the same arguments expected.

```suggestion
   <function>fetchurl</function> with the same arguments expected.
   It expects patch files as a source and and performs normalization
   on them before computing the checksum. For example it will remove 
   comments or other unstable parts that are sometimes added 
   by version control systems and can change over time.
```
