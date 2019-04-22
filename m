From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytorch: fix CUDA support
Date: Mon, 22 Apr 2019 02:53:19 +0000
Message-ID: <57438.c485309220@nixpkgs.nixlore.dev>
In-Reply-To: <57438@nixpkgs.nixlore.dev>
References: <57438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57438#issuecomment-485309220
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirmed that moving `cudatoolkit_joined` from `buildInputs` to `nativeBuildInputs` is sufficient to get CUDA working (`torch.cuda.is_available()` → `True`, `torch.cuda.get_device_name(0)` → `'GeForce GTX 1080'`). It’s required to make `nvcc` available in `PATH` at build time, or CUDA support is disabled, with a warning buried in the build log:

```
which: no nvcc in (/nix/store/lmwk7mg8y79m3izdxdlckdn385x7jgl7-python3-3.7.3/bin:/nix/store/r3p6lbws0mp0lp8jwvivl68qcbzdvy8k-python3.7-setuptools-40.8.0/bin:/nix/store/vb8h3l9jvprlb34a0fjw4g6r7dv329ka-cmake-3.13.4/bin:/nix/store/f2bc62h4xcnqhbgppz199aqikxy164jj-util-linux-2.33.1-bin/bin:/nix/store/lil4rsy5ng1dq5232r6xhgfrvjrkmkmf-which-2.21/bin:/nix/store/lmwk7mg8y79m3izdxdlckdn385x7jgl7-python3-3.7.3/bin:/nix/store/409rs332a9qqkg5xd648j0rx01v6f7a7-python3.7-coverage-4.5.2/bin:/nix/store/bd2sn66007fvkvvn2sk3ga69dgpxpsqq-patchelf-0.9/bin:/nix/store/y60j0zq2j50iaaqjn39i18hkhp277zfy-gcc-wrapper-7.4.0/bin:/nix/store/pm4rg0bdiaj5b748kncp9vf7n3x446sd-gcc-7.4.0/bin:/nix/store/f5wl80zkrd3fc1jxsljmnpn7y02lz6v1-glibc-2.27-bin/bin:/nix/store/baylddnb83lh45v3fz15ddhbpxbdb7m7-coreutils-8.31/bin:/nix/store/1n593wk7xhygrxi2nwah6f93ksd4if8i-binutils-wrapper-2.31.1/bin:/nix/store/1kl6ms8x56iyhylb2r83lq7j3jbnix7w-binutils-2.31.1/bin:/nix/store/f5wl80zkrd3fc1jxsljmnpn7y02lz6v1-glibc-2.27-bin/bin:/nix/store/baylddnb83lh45v3fz15ddhbpxbdb7m7-coreutils-8.31/bin:/nix/store/baylddnb83lh45v3fz15ddhbpxbdb7m7-coreutils-8.31/bin:/nix/store/r432g6h0qy7wq18kksdbm9f72h0wx7yv-findutils-4.6.0/bin:/nix/store/2hr6x9f9ivljdr2dkh4sz2wyhmpn8xmc-diffutils-3.7/bin:/nix/store/h67k75i4wm7jkyaan97xzw0g38vm3yxa-gnused-4.7/bin:/nix/store/pyfxqzjkffbs8c0cg28bvspmyb8rvdc8-gnugrep-3.3/bin:/nix/store/b9kmciqh6n9z2b1lg4dlfbh1qzq2pq8z-gawk-4.2.1/bin:/nix/store/4c2akixx0smyz2xbwpfa41bk7gf7rq6f-gnutar-1.31/bin:/nix/store/d9cv4lh32as716x3d9p9ikdh7j2kqrdh-gzip-1.10/bin:/nix/store/plcgyqkiqb599q42cczkqhnrii6pav6w-bzip2-1.0.6.0.1-bin/bin:/nix/store/yg76yir7rkxkfz6p77w4vjasi3cgc0q6-gnumake-4.2.1/bin:/nix/store/yjkch3aia9ny4dq42dbcjrdwqb1y8c33-bash-4.4-p23/bin:/nix/store/xkzym3c0r5368lxs2m9h247c93m0hiv2-patch-2.7.6/bin:/nix/store/5zdqndi3fk72n4drd38wzmgbrqhlaciv-xz-5.2.4-bin/bin)
```

Possibly other changes may be desirable for cross-compilation; all I know is that this one is necessary for the normal case. Submitted as #60002.

As for @smatting’s comment:

> Could you please add this as a comment on the top of the package?
> 
> ```
> # NOTE: To be able to use the CUDA version of this package,
> # you need to manually load the CUDA library from your installed nvidia driver.
> # On a NixOs machine this can be done by adding
> #
> # environment.variables = {
> #     LD_PRELOAD = "${pkgs.linuxPackages.nvidia_x11}/lib/libcuda.so:${pkgs.linuxPackages.nvidia_x11}/lib/libnvidia-fatbinaryloader.so";
> # };
> #
> # to your configuration.nix
> ```

I didn’t need any such configuration. I simply configured `services.xserver.videoDrivers = [ "nvidia" ];`, which caused NixOS to add `/run/opengl-driver/lib` (a symlink to `${nvidia_x11}/lib`) to `LD_LIBRARY_PATH`, which is enough to allow PyTorch to find the needed libraries. Force-loading libraries into every process with `LD_PRELOAD` may have unintended side effects.
