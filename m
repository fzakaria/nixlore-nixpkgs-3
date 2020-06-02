From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Tue, 02 Jun 2020 00:13:18 +0000
Message-ID: <88767.rc433553552@nixpkgs.nixlore.dev>
In-Reply-To: <88767.patch.fa88c7e933aa@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.patch.fa88c7e933aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r433553552
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/squeekboard/default.nix b/pkgs/applications/misc/squeekboard/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "1nrihpffr91p3ipif5k5z9vcvkwxk6qy8hp93w13s7gnwl2g93hx";
> +  };
> +
> +  patches = [
> +    ./desktop-in.patch
> +    # This patch removes the unused dependency 'libcroco' the from meson.build
> +    ( fetchpatch {

```suggestion
    # Use absolute exec path in the desktop file.
    # https://source.puri.sm/Librem5/squeekboard/merge_requests/352
    ./desktop-in.patch

    # Remove the unused dependency 'libcroco' the from meson.build.
    # https://source.puri.sm/Librem5/squeekboard/merge_requests/351
    (fetchpatch {
```
