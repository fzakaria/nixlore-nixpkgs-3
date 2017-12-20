From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chrootenv: resolve #32802, #32876, #32877, #32878
Date: Wed, 20 Dec 2017 23:15:00 +0000
Message-ID: <32899.rc158160870@nixpkgs.nixlore.dev>
In-Reply-To: <32899.patch.08156be32705@nixpkgs.nixlore.dev>
References: <32899@nixpkgs.nixlore.dev> <32899.patch.08156be32705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32899#discussion_r158160870
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv/chrootenv.c b/pkgs/build-support/build-fhs-userenv/chrootenv.c
> @@ -170,7 +239,8 @@ int main(int argc, char *argv[]) {
>    if (waitpid(cpid, &status, 0) < 0)
>      errorf(EX_OSERR, "waitpid");
> 
> -  if (nftw(root, nftw_rm, getdtablesize(), FTW_DEPTH | FTW_MOUNT | FTW_PHYS) < 0)
> +  if (nftw(root, nftw_rm, getdtablesize(), FTW_DEPTH | FTW_MOUNT | FTW_PHYS) <
> +      0)

Write return code to a local variable instead of line wrapping here for readability.
