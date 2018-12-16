From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ps2client: init at 2018-10-18
Date: Sun, 16 Dec 2018 19:11:34 +0000
Message-ID: <52396.rc241992268@nixpkgs.nixlore.dev>
In-Reply-To: <52396.patch.dd6742bece98@nixpkgs.nixlore.dev>
References: <52396@nixpkgs.nixlore.dev> <52396.patch.dd6742bece98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52396#discussion_r241992268
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ps2client/default.nix b/pkgs/applications/networking/ps2client/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  installPhase = ''
> +    make PREFIX=$out install
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Desktop clients to interact with ps2link and ps2netfs";
> +    homepage = https://github.com/ps2dev/ps2client;
> +    license = "BSD-like";

We have a list of licenses, you can find them here: https://github.com/NixOS/nixpkgs/blob/master/lib/licenses.nix

In that particular case, it appears to be a BSD 3-Clause:

```suggestion
    license = licenses.bsd3;
```
