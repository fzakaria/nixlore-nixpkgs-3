From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Fixup some glib/gtk vala FTBFS
Date: Thu, 03 Oct 2019 19:21:53 +0000
Message-ID: <70344.rc331210262@nixpkgs.nixlore.dev>
In-Reply-To: <70344.patch.4631a07f51e2@nixpkgs.nixlore.dev>
References: <70344@nixpkgs.nixlore.dev> <70344.patch.4631a07f51e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70344#discussion_r331210262
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/font-manager/default.nix b/pkgs/applications/misc/font-manager/default.nix
> @@ -42,6 +42,10 @@ stdenv.mkDerivation rec {
>      "-Ddisable_pycompile=true"
>    ];
>  
> +  patches = [
> +    ./fix-build-vala-0.46.patch

```suggestion
    # fix build with Vala 0.46
    (fetchpatch {
      url = "https://github.com/FontManager/font-manager/commit/c73b40de11f376f4515a0edfe97fb3721a264b35.patch";
      sha256 = "0lacwsifgvda2r3z6j2a0svdqr6mgav7zkvih35xa8155y8wfpnw";
      excludes = [ "fedora/font-manager.spec" ];
    })
```
