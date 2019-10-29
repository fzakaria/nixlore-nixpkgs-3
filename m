From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libck: init at 0.7.0
Date: Tue, 29 Oct 2019 12:18:06 +0000
Message-ID: <72144.rc340040348@nixpkgs.nixlore.dev>
In-Reply-To: <72144.patch.3519a16e5086@nixpkgs.nixlore.dev>
References: <72144@nixpkgs.nixlore.dev> <72144.patch.3519a16e5086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72144#discussion_r340040348
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libck/default.nix b/pkgs/development/libraries/libck/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  dontDisableStatic = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "High-performance concurrency research library";
> +    longDescription = ''
> +      Concurrency primitives, safe memory reclamation mechanisms and non-blocking data structures for the research, design and implementation of high performance concurrent systems.
> +    '';
> +    license = licenses.asl20;

```suggestion
    license = with licenses; [ asl20 bsd2 ];
```

http://concurrencykit.org/ mentions license as "Simplified BSD License" which is another name for the 2-clause BSD license. https://github.com/concurrencykit/ck/blob/master/LICENSE has the 2-clause BSD license first but says that src/ck_hp.c also has the ASL2.0 license. :woman_shrugging:

Also the license and source code license headers seem to have a line "All Rights Reserved", I'm not really sure what that means but it seems ok to just ignore in my opinion given the bsd2 license text also always there.
