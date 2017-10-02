From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatically generate LUA_PATH
Date: Mon, 02 Oct 2017 07:34:32 +0000
Message-ID: <29957.c333460571@nixpkgs.nixlore.dev>
In-Reply-To: <29957@nixpkgs.nixlore.dev>
References: <29957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29957#issuecomment-333460571
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

arf I can't make anything work reliably. An envHook works on the native dependencies (nativeBuildInputs + propagatedNativeBuildInputs) as shown in stdenv/generic/setup.sh

```
_addToNativeEnv() {
    local pkg="$1"
    if [[ -n "${crossConfig:-}" ]]; then
        local -i depOffset=-1
    else
        local -i depOffset=0
    fi

    # Run the package-specific hooks set by the setup-hook scripts.
    runHook envHook "$pkg"
}

for i in ${nativePkgs+"${nativePkgs[@]}"}; do
    _addToNativeEnv "$i"
done

for i in ${nativePkgs+"${nativePkgs[@]}"}; do
    _addToNativeEnv "$i"
done
    declare -a nativePkgs
    for i in ${nativeBuildInputs:-} ${defaultNativeBuildInputs:-} ${propagatedNativeBuildInputs:-}; do
        findInputs "$i" nativePkgs propagated-native-build-inputs
    done
```

 but it is not run on the package itself; in situations where I run 
`$ nix-shell -p lua52Packages.cjson `
the envHook won't look at cjson directory. Even if cjson depends on i.e. lpeg. then the hook will add lpeg but not cjson.
I notice  don't get the mechanism of having a setupHook in the interpreters for the same reason. cjson adds lua  as a buildInput  but is not a nativeBuildInput of lua so the envHook installed by lua won't find cjson either. 

I don't get how but doing
`nix-shell -p python36Packages.six ~/nixpkgs2`
will pull the python interpreter too in `nativePkgs` :s 
```
buildInputs='/nix/store/08g2fqyk93s3hyd4d7lhxr7k5lgnnsal-python3.6-six-1.10.0 /nix/store/0lqkw7k9spha405a4v0i90nq1952n5gq-nixpkgs2'
defaultBuildInputs=
defaultNativeBuildInputs='/nix/store/bl1mv4i6ywns4hy0nvbdn93m9i12ryna-patchelf-0.9 /nix/store/dy1fjqfnk1w0q2nix38b21cjqx218val-paxctl-0.9 /nix/store/mjjy30kxz775bhhi6j9phw81qh6dsbrf-
move-docs.sh /nix/store/81ikflgpwzgjk8b5vmvg9gaw9mbkc86k-compress-man-pages.sh /nix/store/vgz4sms56q3dnwrvcpkjq26vs16gr646-strip.sh /nix/store/xfgjfjcq34fwfbfi1idp2nh81kpigch7-patch-
shebangs.sh /nix/store/j1q2bm9qjrhr6q2z819dgzi7bmy3hhjq-audit-tmpdir.sh /nix/store/scf9318hx6pad0wf0qx8a79h635aamfb-multiple-outputs.sh /nix/store/z82dl6ialp166drqihzkz67nkl6w3l16-mo
ve-sbin.sh /nix/store/a92kz10cwkpa91k5239inl3fd61zp5dh-move-lib64.sh /nix/store/15kgcm8hnd99p7plqzx7p4lcr2jni4df-set-source-date-epoch-to-latest.sh '
dontAddDisableDepTrack=1
envHooks=([0]="addPythonPath")
fixupOutputHooks=([0]="if [ -z \"\$dontPatchELF\" ]; then patchELF \"\$prefix\"; fi" [1]="if [ -z \"\$dontGzipMan\" ]; then compressManPages \"\$prefix\"; fi" [2]="_doStrip" [3]="if 
[ -z \"\$dontPatchShebangs\" -a -e \"\$prefix\" ]; then patchShebangs \"\$prefix\"; fi" [4]="if [ -z \"\$noAuditTmpdir\" -a -e \"\$prefix\" ]; then auditTmpdir \"\$prefix\"; fi" [5]=
"_moveSbin" [6]="_moveLib64")
i=/nix/store/15kgcm8hnd99p7plqzx7p4lcr2jni4df-set-source-date-epoch-to-latest.sh
initialPath='/nix/store/d4yib20lqn7krrqmm0wwbwjxjfa78xqp-coreutils-8.28 /nix/store/871adhqrxl37bpi5w9g9g6y0i1n4f9cd-findutils-4.6.0 /nix/store/kkrg56qh1l655bcdr6amyp7k59ndf81z-diffut
ils-3.6 /nix/store/h5c2vfaxhpv7v0p1vlh3h7sdiphsi4rv-gnused-4.4 /nix/store/s6wz7l5h0ya6qciy0xcxwv05l50snfy8-gnugrep-3.1 /nix/store/pyqzyl3yvam1magahsm8xahx5hs1ngh9-gawk-4.1.4 /nix/sto
re/kpnj0h0340wd0i86q0523527ikbz62ll-gnutar-1.29 /nix/store/abk6h8g0hj6dyk75h320mgls3ygshl0w-gzip-1.8 /nix/store/by3lqpgph3c4maz6vb2xhd64vhagfc67-bzip2-1.0.6.0.1-bin /nix/store/8g2x5q
jqyv9a7glmvpzv1wylnbf1cwvw-gnumake-4.2.1 /nix/store/flb9ar1xdd13c606aa4my9miy3iv4vyk-bash-4.4-p12 /nix/store/44dbwrwfy6lj45jy02d0rjbj9930nwf3-patch-2.7.5 /nix/store/zv86mp9qr1kk2sxv1
74fxrmly82wakr0-xz-5.2.3-bin'
name=shell
nativeBuildInputs=
nativePkgs=([0]="/nix/store/08g2fqyk93s3hyd4d7lhxr7k5lgnnsal-python3.6-six-1.10.0" [1]="/nix/store/85b2460h34awjgyczh8mr542x2xq765y-python3-3.6.2" [2]="/nix/store/2jm5gz3dd744qvrx7ml
mwmyyk0l1i56s-python3.6-setuptools-36.4.0" [3]="/nix/store/vr7f6k4746c50paan4zjr5ax8j2rdx2w-nixpkgs2" [4]="/nix/store/bl1mv4i6ywns4hy0nvbdn93m9i12ryna-patchelf-0.9" [5]="/nix/store/d
y1fjqfnk1w0q2nix38b21cjqx218val-paxctl-0.9" [6]="/nix/store/mjjy30kxz775bhhi6j9phw81qh6dsbrf-move-docs.sh" [7]="/nix/store/81ikflgpwzgjk8b5vmvg9gaw9mbkc86k-compress-man-pages.sh" [8]
="/nix/store/vgz4sms56q3dnwrvcpkjq26vs16gr646-strip.sh" [9]="/nix/store/xfgjfjcq34fwfbfi1idp2nh81kpigch7-patch-shebangs.sh" [10]="/nix/store/j1q2bm9qjrhr6q2z819dgzi7bmy3hhjq-audit-tm
pdir.sh" [11]="/nix/store/scf9318hx6pad0wf0qx8a79h635aamfb-multiple-outputs.sh" [12]="/nix/store/z82dl6ialp166drqihzkz67nkl6w3l16-move-sbin.sh" [13]="/nix/store/a92kz10cwkpa91k5239in
l3fd61zp5dh-move-lib64.sh" [14]="/nix/store/15kgcm8hnd99p7plqzx7p4lcr2jni4df-set-source-date-epoch-to-latest.sh")
out=/nix/store/25kb0wv68cb2i2rr34ifb72kzrn7gs3h-shell
```
When I do `nix-shell -p lua52Packages.cjson ~/nixpkgs2`  
even though buildLuaPackage automatically adds lua as a buildInput, it doesn't get pulled as python does and so doesn't install the lua interpreter envHook either.
There is comment in mk-python-derivation saying sthg related to nix-shell. 
```
  # propagate python/setuptools to active setup-hook in nix-shell
  propagatedBuildInputs = propagatedBuildInputs ++ [ python setuptools ];
```

Reading through man nix-shell, -p creates an environment so I suppose python does sthg special when nix-shell creates its environment while lua doesn't ?
