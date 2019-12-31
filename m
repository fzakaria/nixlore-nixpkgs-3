From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: Fix perl-substitution in rrsync
Date: Tue, 31 Dec 2019 18:07:58 +0000
Message-ID: <76749.rc362257854@nixpkgs.nixlore.dev>
In-Reply-To: <76749.patch.c8527a8c2a48@nixpkgs.nixlore.dev>
References: <76749@nixpkgs.nixlore.dev> <76749.patch.c8527a8c2a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76749#discussion_r362257854
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/rsync/rrsync.nix b/pkgs/applications/networking/sync/rsync/rrsync.nix
> @@ -17,6 +17,7 @@ stdenv.mkDerivation {
>  
>    postPatch = ''
>      substituteInPlace support/rrsync --replace /usr/bin/rsync ${rsync}/bin/rsync
> +    substituteInPlace support/rrsync --replace /usr/bin/perl ${perl}/bin/perl

perl is only used in the shebang, which are automatically patched in the Fixup phase. This is not needed?

```
# grep perl /nix/store/mlqrgi2rly20c1v2vnnf2glax4v334lq-rrsync-3.1.3/bin/rrsync 
#!/nix/store/ihgwxaqh6c80kh581vhw8lkgljd4mdnv-perl-5.30.1/bin/perl
```
