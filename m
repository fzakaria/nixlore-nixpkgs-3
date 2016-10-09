From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update the packaged Bazel to 0.3.2, and also make it actually work.
Date: Sun, 09 Oct 2016 10:38:08 +0000
Message-ID: <19380.rc82519843@nixpkgs.nixlore.dev>
In-Reply-To: <19380.patch.81c82bb5d6ff@nixpkgs.nixlore.dev>
References: <19380@nixpkgs.nixlore.dev> <19380.patch.81c82bb5d6ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19380#discussion_r82519843
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -1,35 +1,70 @@
> [...]
> +  version = "0.3.2";
> +
> +  meta = with stdenv.lib; {
> +    homepage = http://github.com/bazelbuild/bazel/;
> +    description = "Build tool that builds code quickly and reliably";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.philandstuff ];
> +    platforms = [ "x86_64-linux" ];

i686 also worked for me. I think it is fair to say:

```
platforms = platforms.linux;
```
