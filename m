From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add Rambox and Franz messengers
Date: Mon, 03 Oct 2016 14:49:33 +0000
Message-ID: <19197.rc81565658@nixpkgs.nixlore.dev>
In-Reply-To: <19197.rc81555130@nixpkgs.nixlore.dev>
References: <19197@nixpkgs.nixlore.dev> <19197.rc81555130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19197#discussion_r81565658
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/franz/default.nix b/pkgs/applications/networking/instant-messengers/franz/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    ln -s $out/share/franz/Franz $out/bin
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A free messaging app that combines chat & messaging services into one application";
> +    homepage = http://meetfranz.com;
> +    license = licenses.free;
> +    platforms = ["x86_64-linux"];

since this package mainly unpack the tar archive:

```
hydraPlatforms = [];
```

would save a view megabyte each rebuild.
