From: "krey" <krey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: can't install kernel with JuniperKernel
Date: Wed, 11 Apr 2018 07:15:58 +0000
Message-ID: <38733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38733
X-GitHub-Login: krey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When JuniperKernel installs the kernelspec, it [uses](https://github.com/JuniperKernel/JuniperKernel/blob/master/R/kernelspec.R#L27) `$R_HOME` to figure out where the R executable lives. `$R_HOME` is set to unwrapped R (see below) which doesn't have any of the packages, so the kernelspec produced is wrong. When used inside jupyter, it will not be able to find Juniper and the kernel will not work.

Related: https://github.com/NixOS/nixpkgs/issues/16485#issuecomment-259832281

### Steps to reproduce
```shell
> nix-shell -p "rWrapper.override{ packages = with rPackages; [JuniperKernel]; }" 
> R --slave -e "JuniperKernel::installJuniper(prefix='/tmp')"
...
> cat /tmp/share/jupyter/kernels/juniper_r3.4.3/kernel.json 
{
  "argv": ["/nix/store/lkf89b6lpkzp96cahswcsfs83qxy759z-R-3.4.3/lib/R/bin/R", "--slave", "-e", "JuniperKernel::bootKernel()", "--args", "{connection_file}"],
  "display_name": "R 3.4.3 (Juniper)",
  "language": "R"
}
```
but that's the wrong R (the unwrapped one). The right one is:
```shell
> readlink -f `which R`
/nix/store/s39mhjww2wvk4v6gmlmcjydxr379mq0s-R-3.4.3-wrapper/bin/R
```
```shell
> JUPYTER_PATH=/tmp/share/jupyter jupyter notebook
...open a notebook...
Error in loadNamespace(name) : there is no package called ‘JuniperKernel’
Calls: :: ... tryCatch -> tryCatchList -> tryCatchOne -> <Anonymous>
Execution halted
```
### Further thoughts

One of the key things `rWrapper` [does](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/r-modules/wrapper.nix) is to set `$R_LIBS_SITE`:
```shell
> cat `which R`
#! /nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash -e
export R_LIBS_SITE='/nix/store/ab4w1rfq4say1vk5mahplf6bp8na9dna-r-boot-1.3-20/library:/nix/store/r2zns9ivqrbjw53596rlals4ayfi1l1r-r-class-7.3-14/library:/nix/store/bdf7ppplrqnr145c8bxasqk37ab7xqz9-r-MASS-7.3-48/library:/nix/store/2da5qfiyccw3lvyd80p627hqw5qs7a1r-r-cluster-2.0.6/library:/nix/store/9ri478zvkr2siq8vimy28dpp5q04xvdw-r-codetools-0.2-15/library:/nix/store/nycfvgspc97qglyws2mv1iim68njwg9q-r-foreign-0.8-69/library:/nix/store/fmbsp9x2p164k8czdkpphas9hi9qfwiv-r-KernSmooth-2.23-15/library:/nix/store/8gp36fycay244hj3h35ny8zlj4darp55-r-lattice-0.20-35/library:/nix/store/b77qwvmppjihy7q48yn4vzfq8p5yanqs-r-Matrix-1.2-12/library:/nix/store/jyw37m97qvn5gzdlzjk28sd09bv1r84g-r-mgcv-1.8-23/library:/nix/store/s6an1j4am6fpvgjlmqb1hfvnhgkvzas1-r-nlme-3.1-131.1/library:/nix/store/s6an1j4am6fpvgjlmqb1hfvnhgkvzas1-r-nlme-3.1-131.1/library:/nix/store/nwi1zpm1lrpjvj9khlihcr19nnky11id-r-nnet-7.3-12/library:/nix/store/8vdgf29isw98bb11lx5v1j5m98gzza5d-r-rpart-4.1-12/library:/nix/store/9v7sjln0bm4ml31byk81zlj7a78044hm-r-spatial-7.3-11/library:/nix/store/1garhfa7g4nasxs40shlqb5dy9fbljrn-r-survival-2.41-3/library:/nix/store/wv2nfs2nhvni654sw9lrqyw26qzq19f4-r-JuniperKernel-1.2.3.0/library:/nix/store/x4c1vjqyjc2a3n1mwv043wk6r0f37icg-r-data.table-1.10.4-3/library:/nix/store/mp5gf8ci592w9zw4rry0gqfm1wxdpvj3-r-gdtools-0.1.6/library:/nix/store/s92s0msxjc9sd8gz3lgzkb6ji23c7x7r-r-Rcpp-0.12.15/library:/nix/store/pc0mb8m71108l9kcn5bdzjwzwj8fz6dw-r-withr-2.1.1/library:/nix/store/q2mzbyx2fxg6lplycbmr55m9697r2zzb-r-jsonlite-1.5/library:/nix/store/q9a4mp105ayqd67pdlycj44ljii97812-r-pbdZMQ-0.3-2/library:/nix/store/rws0lq3fa674gin89c3w08jxsjmn1pmi-r-repr-0.12.0/library'${R_LIBS_SITE:+':'}$R_LIBS_SITE
exec "/nix/store/lkf89b6lpkzp96cahswcsfs83qxy759z-R-3.4.3/bin/R"  "${extraFlagsArray[@]}" "$@"
```
It would be cool if this was exposed in some way and I could do `source ${my-R-env}/bin/activate`.

My current workaround is unpleasant
```shell
> JUPYTER_PATH=/tmp/share/jupyter R --slave -e "system2('jupyter', 'notebook')"
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.32, NixOS, 18.03.131807.489a14add9a (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03, nixos-unstable, nixpkgs-unstable"`
 - channels(krey): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38733
