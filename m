From: "jnetod" <jnetod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux 4.19.38 broke zfs module
Date: Sat, 04 May 2019 02:33:27 +0000
Message-ID: <60907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60907
X-GitHub-Login: jnetod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Last linux update  (https://github.com/NixOS/nixpkgs/commit/e0bf73dbde74e66167bd9ccf385a1fbc228c4036) on NixOS 18.09 broke zfs module.

### Steps to reproduce

Using NixOS 18.09
```
boot = {
    kernelPackages = pkgs.linuxPackages_latest;
    supportedFilesystems = [ "zfs" ];
};
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.37, NixOS, 18.09.2543.41245517a98 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2548.f2132308c45, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
# nixos-rebuild switch
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/2fk59rcy34fshcymysa8jb0xi5zmvhds-zfs-kernel-0.7.12-4.19.38.drv
  /nix/store/hs6nrrncrnhjzbbjgmalb1429mjaqxal-kernel-modules.drv
  /nix/store/0i998ig76gl4zrvprvxbvmc0fj4dda3v-kernel-modules-shrunk.drv
  /nix/store/5xgfmhh6gqk6ndhljad04fcc0ilh2d5w-stage-1-init.sh.drv
  /nix/store/191qxbj6cqr532y0qihvk6hdhxpca01f-initrd.drv
  /nix/store/6xs4g4i9nc2xwvbi0znqrl0mn4x5va4y-nixos-system-fedora-18.09.2548.f2132308c45.drv
building '/nix/store/2fk59rcy34fshcymysa8jb0xi5zmvhds-zfs-kernel-0.7.12-4.19.38.drv'...
unpacking sources
unpacking source archive /nix/store/54k7xqn1k3hq9y9rdhgy4bh85kmyww3m-source
source root is source
patching sources
applying patch /nix/store/7ll8b779q1gvr1n009059kz0h6qaf1w6-zfs-0.7.0-rc3...nixos-zfs-0.7.0-rc3.patch
patching file Makefile.am
patching file include/Makefile.am
patching file include/linux/Makefile.am
Hunk #1 succeeded at 22 (offset 1 line).
patching file include/sys/Makefile.am
Hunk #1 succeeded at 130 (offset 1 line).
patching file include/sys/fm/Makefile.am
patching file include/sys/fm/fs/Makefile.am
patching file include/sys/fs/Makefile.am
patching file module/Makefile.in
Hunk #1 succeeded at 36 (offset 2 lines).
Hunk #2 succeeded at 52 (offset 2 lines).
patching script interpreter paths in scripts
scripts/zpios-survey.sh: interpreter directive changed from "/bin/bash" to "/nix/store/b9p787yqaqi313l9rr0491igjwyzqfmw-bash-4.4-p23/bin/bash"
scripts/zloop.sh: interpreter directive changed from "/bin/bash" to "/nix/store/b9p787yqaqi313l9rr0491igjwyzqfmw-bash-4.4-p23/bin/bash"
scripts/zpios-test/1th-16rc-4rs-1cs-4off.sh: interpreter directive changed from "/bin/bash" to "/nix/store/b9p787yqaqi313l9rr0491igjwyzqfmw-bash-4.4-p23/bin/bash"
scripts/zpios-test/4th-1024rc-4rs-1cs-4off.sh: interpreter directive changed from "/bin/bash" to "/nix/store/b9p787yqaqi313l9rr0491igjwyzqfmw-bash-4.4-p23/bin/bash"
scripts/zpios-test/16th-8192rc-4rs-1cs-4off.sh: interpreter directive changed from "/bin/bash" to "/nix/store/b9p787yqaqi313l9rr0491igjwyzqfmw-bash-4.4-p23/bin/bash"
scripts/zpios-test/1x256th-65536rc-4rs-1cs-4off.sh: interpreter directive changed from "/bin/bash" to "/nix/store/b9p787yqaqi313l9rr0491igjwyzqfmw-bash-4.4-p23/bin/bash"
scripts/zpios-test/256th-65536rc-4rs-1cs-4off.sh: interpreter directive changed from "/bin/bash" to "/nix/store/b9p787yqaqi313l9rr0491igjwyzqfmw-bash-4.4-p23/bin/bash"
scripts/smb.sh: interpreter directive changed from "/bin/bash" to "/nix/store/b9p787yqaqi313l9rr0491igjwyzqfmw-bash-4.4-p23/bin/bash"
scripts/dkms.postbuild: interpreter directive changed from "/bin/bash" to "/nix/store/b9p787yqaqi313l9rr0491igjwyzqfmw-bash-4.4-p23/bin/bash"
scripts/commitcheck.sh: interpreter directive changed from "/bin/bash" to "/nix/store/b9p787yqaqi313l9rr0491igjwyzqfmw-bash-4.4-p23/bin/bash"
scripts/zpios-profile/zpios-profile.sh: interpreter directive changed from "/bin/bash" to "/nix/store/b9p787yqaqi313l9rr0491igjwyzqfmw-bash-4.4-p23/bin/bash"
scripts/zpios-profile/zpios-profile-disk.sh: interpreter directive changed from "/bin/bash" to "/nix/store/b9p787yqaqi313l9rr0491igjwyzqfmw-bash-4.4-p23/bin/bash"
scripts/zpios-profile/zpios-profile-pids.sh: interpreter directive changed from "/bin/bash" to "/nix/store/b9p787yqaqi313l9rr0491igjwyzqfmw-bash-4.4-p23/bin/bash"
scripts/zpios-profile/zpios-profile-pre.sh: interpreter directive changed from "/bin/bash" to "/nix/store/b9p787yqaqi313l9rr0491igjwyzqfmw-bash-4.4-p23/bin/bash"
scripts/zpios-profile/zpios-profile-post.sh: interpreter directive changed from "/bin/bash" to "/nix/store/b9p787yqaqi313l9rr0491igjwyzqfmw-bash-4.4-p23/bin/bash"
scripts/zpios.sh: interpreter directive changed from "/bin/bash" to "/nix/store/b9p787yqaqi313l9rr0491igjwyzqfmw-bash-4.4-p23/bin/bash"
scripts/paxcheck.sh: interpreter directive changed from "/bin/sh" to "/nix/store/b9p787yqaqi313l9rr0491igjwyzqfmw-bash-4.4-p23/bin/sh"
scripts/zpios-sanity.sh: interpreter directive changed from "/bin/bash" to "/nix/store/b9p787yqaqi313l9rr0491igjwyzqfmw-bash-4.4-p23/bin/bash"
scripts/enum-extract.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/jpdrxba87xm2kkxf7skdh8imszv5zc5n-perl-5.28.1/bin/perl -w"
scripts/kmodtool: interpreter directive changed from "/bin/bash" to "/nix/store/b9p787yqaqi313l9rr0491igjwyzqfmw-bash-4.4-p23/bin/bash"
scripts/zfs.sh: interpreter directive changed from "/bin/bash" to "/nix/store/b9p787yqaqi313l9rr0491igjwyzqfmw-bash-4.4-p23/bin/bash"
scripts/zpool-create.sh: interpreter directive changed from "/bin/bash" to "/nix/store/b9p787yqaqi313l9rr0491igjwyzqfmw-bash-4.4-p23/bin/bash"
scripts/zfs2zol-patch.sed: interpreter directive changed from "/bin/sed -f" to "/nix/store/j2kj1w5glbr5pg39ssihqk5622jjsghs-gnused-4.5/bin/sed -f"
scripts/zol2zfs-patch.sed: interpreter directive changed from "/bin/sed -f" to "/nix/store/j2kj1w5glbr5pg39ssihqk5622jjsghs-gnused-4.5/bin/sed -f"
scripts/zfs-tests.sh: interpreter directive changed from "/bin/bash" to "/nix/store/b9p787yqaqi313l9rr0491igjwyzqfmw-bash-4.4-p23/bin/bash"
scripts/dkms.mkconf: interpreter directive changed from "/bin/sh" to "/nix/store/b9p787yqaqi313l9rr0491igjwyzqfmw-bash-4.4-p23/bin/sh"
scripts/zimport.sh: interpreter directive changed from "/bin/bash" to "/nix/store/b9p787yqaqi313l9rr0491igjwyzqfmw-bash-4.4-p23/bin/bash"
scripts/zfs-helpers.sh: interpreter directive changed from "/bin/bash" to "/nix/store/b9p787yqaqi313l9rr0491igjwyzqfmw-bash-4.4-p23/bin/bash"
scripts/cstyle.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/jpdrxba87xm2kkxf7skdh8imszv5zc5n-perl-5.28.1/bin/perl"
autoreconfPhase
autoreconf: Entering directory `.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force -I config
autoreconf: configure.ac: tracing
autoreconf: running: libtoolize --copy --force
libtoolize: putting auxiliary files in AC_CONFIG_AUX_DIR, 'config'.
libtoolize: copying file 'config/ltmain.sh'
libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'config'.
libtoolize: copying file 'config/libtool.m4'
libtoolize: copying file 'config/ltoptions.m4'
libtoolize: copying file 'config/ltsugar.m4'
libtoolize: copying file 'config/ltversion.m4'
libtoolize: copying file 'config/lt~obsolete.m4'
autoreconf: running: /nix/store/j9i8rzdnx55iidmqavb3xlgmfgplwj6s-autoconf-2.69/bin/autoconf --force
autoreconf: running: /nix/store/j9i8rzdnx55iidmqavb3xlgmfgplwj6s-autoconf-2.69/bin/autoheader --force
autoreconf: running: automake --add-missing --copy --force-missing
configure.ac:49: installing 'config/compile'
configure.ac:39: installing 'config/config.guess'
configure.ac:39: installing 'config/config.sub'
configure.ac:42: installing 'config/install-sh'
configure.ac:42: installing 'config/missing'
cmd/mount_zfs/Makefile.am: installing 'config/depcomp'
autoreconf: Leaving directory `.'
configuring
autoreconf: Entering directory `.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force -I config
autoreconf: configure.ac: tracing
autoreconf: running: libtoolize --copy --force
libtoolize: putting auxiliary files in AC_CONFIG_AUX_DIR, 'config'.
libtoolize: copying file 'config/ltmain.sh'
libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'config'.
libtoolize: copying file 'config/libtool.m4'
libtoolize: copying file 'config/ltoptions.m4'
libtoolize: copying file 'config/ltsugar.m4'
libtoolize: copying file 'config/ltversion.m4'
libtoolize: copying file 'config/lt~obsolete.m4'
autoreconf: running: /nix/store/j9i8rzdnx55iidmqavb3xlgmfgplwj6s-autoconf-2.69/bin/autoconf --force
autoreconf: running: /nix/store/j9i8rzdnx55iidmqavb3xlgmfgplwj6s-autoconf-2.69/bin/autoheader --force
autoreconf: running: automake --add-missing --copy --force-missing
configure.ac:49: installing 'config/compile'
configure.ac:42: installing 'config/missing'
cmd/mount_zfs/Makefile.am: installing 'config/depcomp'
autoreconf: Leaving directory `.'
fixing libtool script ./config/ltmain.sh
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/pdwdg4yh97ppwybj854db4q0slrl5m6i-zfs-kernel-0.7.12-4.19.38 --with-config=kernel --with-linux=/nix/store/q6d50yz94bprkymakpb100cwpl6c87xb-linux-4.19.38-dev/lib/modules/4.19.38/source --with-linux-obj=/nix/store/q6d50yz94bprkymakpb100cwpl6c87xb-linux-4.19.38-dev/lib/modules/4.19.38/build --with-spl=/nix/store/5f60k8blgvjw230815029acq9zlbyd8q-spl-0.7.12-4.19.38/libexec/spl --libexecdir=/nix/store/pdwdg4yh97ppwybj854db4q0slrl5m6i-zfs-kernel-0.7.12-4.19.38/libexec
checking for gawk... gawk
checking metadata... META file
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking target system type... x86_64-pc-linux-gnu
checking whether to enable maintainer-specific portions of Makefiles... no
checking whether make supports nested variables... yes
checking for a BSD-compatible install... /nix/store/68z2cvbzws1pn0z8dhgfkmws75r2z7gm-coreutils-8.29/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/68z2cvbzws1pn0z8dhgfkmws75r2z7gm-coreutils-8.29/bin/mkdir -p
checking whether make sets $(MAKE)... yes
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether gcc accepts -g... yes
checking for gcc option to accept ISO C89... none needed
checking whether gcc understands -c and -o together... yes
checking whether make supports the include directive... yes (GNU style)
checking dependency style of gcc... none
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/j2kj1w5glbr5pg39ssihqk5622jjsghs-gnused-4.5/bin/sed
checking for grep that handles long lines and -e... /nix/store/xkzmszz7vp1wdgbpyfvb1wns2qlx9mhz-gnugrep-3.1/bin/grep
checking for egrep... /nix/store/xkzmszz7vp1wdgbpyfvb1wns2qlx9mhz-gnugrep-3.1/bin/grep -E
checking for fgrep... /nix/store/xkzmszz7vp1wdgbpyfvb1wns2qlx9mhz-gnugrep-3.1/bin/grep -F
checking for ld used by gcc... ld
checking if the linker (ld) is GNU ld... yes
checking for BSD- or MS-compatible name lister (nm)... nm
checking the name lister (nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 1572864
checking how to convert x86_64-pc-linux-gnu file names to x86_64-pc-linux-gnu format... func_convert_file_noop
checking how to convert x86_64-pc-linux-gnu file names to toolchain format... func_convert_file_noop
checking for ld option to reload object files... -r
checking for objdump... objdump
checking how to recognize dependent libraries... pass_all
checking for dlltool... dlltool
checking how to associate runtime and link libraries... printf %s\n
checking for archiver @FILE support... @
checking for strip... strip
checking for ranlib... ranlib
checking command to parse nm output from gcc object... ok
checking for sysroot... no
checking for a working dd... /nix/store/68z2cvbzws1pn0z8dhgfkmws75r2z7gm-coreutils-8.29/bin/dd
checking how to truncate binary pipes... /nix/store/68z2cvbzws1pn0z8dhgfkmws75r2z7gm-coreutils-8.29/bin/dd bs=4096 count=1
./configure: line 6821: /usr/bin/file: No such file or directory
checking for mt... no
checking if : is a manifest tool... no
checking how to run the C preprocessor... gcc -E
checking for ANSI C header files... yes
checking for sys/types.h... yes
checking for sys/stat.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for memory.h... yes
checking for strings.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for unistd.h... yes
checking for dlfcn.h... yes
checking for objdir... .libs
checking if gcc supports -fno-rtti -fno-exceptions... no
checking for gcc option to produce PIC... -fPIC -DPIC
checking if gcc PIC flag -fPIC -DPIC works... yes
checking if gcc static flag -static works... no
checking if gcc supports -c -o file.o... yes
checking if gcc supports -c -o file.o... (cached) yes
checking whether the gcc linker (ld) supports shared libraries... yes
checking whether -lc should be explicitly linked in... no
checking dynamic linker characteristics... GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking dependency style of gcc... none
checking whether to build with code coverage support... no
checking zfs author... OpenZFS on Linux
checking zfs license... CDDL
checking linux distribution...
checking default package type... rpm
checking default init directory... /nix/store/pdwdg4yh97ppwybj854db4q0slrl5m6i-zfs-kernel-0.7.12-4.19.38/etc/init.d
checking default init script type... lsb
checking default init config direectory... /etc/default
checking whether initramfs-tools is available... no
checking whether rpm is available... no
checking whether rpmbuild is available... no
checking whether spec files are available... yes (rpm/generic/*.spec.in)
checking whether dpkg is available... no
checking whether dpkg-buildpackage is available... no
checking whether alien is available... no
checking zfs config... kernel
checking for -Wno-unused-but-set-variable support... yes
checking for -Wno-bool-compare support... yes
checking whether host toolchain supports SSE... yes
checking whether host toolchain supports SSE2... yes
checking whether host toolchain supports SSE3... yes
checking whether host toolchain supports SSSE3... yes
checking whether host toolchain supports SSE4.1... yes
checking whether host toolchain supports SSE4.2... yes
checking whether host toolchain supports AVX... yes
checking whether host toolchain supports AVX2... yes
checking whether host toolchain supports AVX512F... yes
checking whether host toolchain supports AVX512CD... yes
checking whether host toolchain supports AVX512DQ... yes
checking whether host toolchain supports AVX512BW... yes
checking whether host toolchain supports AVX512IFMA... yes
checking whether host toolchain supports AVX512VBMI... yes
checking whether host toolchain supports AVX512PF... yes
checking whether host toolchain supports AVX512ER... yes
checking whether host toolchain supports AVX512VL... yes
checking for target asm dir... asm-x86_64
checking kernel source directory... /nix/store/q6d50yz94bprkymakpb100cwpl6c87xb-linux-4.19.38-dev/lib/modules/4.19.38/source
checking kernel build directory... /nix/store/q6d50yz94bprkymakpb100cwpl6c87xb-linux-4.19.38-dev/lib/modules/4.19.38/build
checking kernel source version... 4.19.38
checking kernel file name for module symbols... Module.symvers
checking spl source directory... /nix/store/5f60k8blgvjw230815029acq9zlbyd8q-spl-0.7.12-4.19.38/libexec/spl
checking spl build directory... /nix/store/5f60k8blgvjw230815029acq9zlbyd8q-spl-0.7.12-4.19.38/libexec/spl/4.19.38
checking spl source version... 0.7.12-1
checking spl file name for module symbols... Module.symvers
checking whether modules can be built... yes
checking for compile-time stack validation (objtool)... yes
checking whether kernel was built with 16K or larger stacks... yes
checking whether kernel was built with CONFIG_DEBUG_LOCK_ALLOC... no
checking whether DECLARE_EVENT_CLASS() is available... no
checking whether current->bio_tail exists... no
checking whether current->bio_list exists... yes
checking whether super_block->s_user_ns exists... yes
checking whether submit_bio() wants 1 arg... yes
checking whether bops->check_events() exists... yes
checking whether bops->release() is void... void
checking whether kernel defines fmode_t... yes
checking whether blkdev_get() wants 3 args... yes
checking whether blkdev_get_by_path() is available... yes
checking whether open_bdev_exclusive() is available... no
checking whether lookup_bdev() wants 1 arg... yes
checking whether invalidate_bdev() wants 1 arg... yes
checking whether bdev_logical_block_size() is available... yes
checking whether bdev_physical_block_size() is available... yes
checking whether bio has bi_iter... yes
checking whether BIO_RW_FAILFAST_* are defined... no
checking whether bio_set_dev() exists... yes
checking whether REQ_FAILFAST_MASK is defined... yes
checking whether REQ_OP_DISCARD is defined... yes
checking whether REQ_OP_SECURE_ERASE is defined... yes
checking whether REQ_OP_FLUSH is defined... yes
checking whether bio->bi_opf is defined... yes
checking whether bio_end_io_t wants 1 arg... yes
checking whether bio->bi_status exists... yes
checking whether BIO_RW_BARRIER is defined... no
checking whether BIO_RW_DISCARD is defined... no
checking whether blk_queue bdi is dynamic... yes
checking whether blk_queue_flag_clear() exists... yes
checking whether blk_queue_flag_set() exists... yes
checking whether blk_queue_flush() is available... no
checking whether blk_queue_write_cache() exists... yes
checking whether blk_queue_write_cache() is GPL-only... yes
checking whether blk_queue_max_hw_sectors() is available... yes
checking whether blk_queue_max_segments() is available... yes
checking whether the BIO_RW_UNPLUG enum is available... no
checking whether struct blk_plug is available... yes
checking whether get_disk_and_module() is available... yes
checking whether get_disk_ro() is available... yes
checking whether get_gendisk() is available... yes
checking whether bio_set_op_attrs is available... yes
checking whether generic_readlink is global... no
checking whether ql->discard_granularity is available... yes
checking whether super_block uses const struct xattr_handler... yes
checking whether xattr_handler has name... yes
checking whether xattr_handler->get() wants both dentry and inode... yes
checking whether xattr_handler->set() wants both dentry and inode... yes
checking whether xattr_handler->list() wants simple... yes
checking whether inode_owner_or_capable() exists... yes
checking whether posix_acl_from_xattr() needs user_ns... yes
checking whether posix_acl_release() is available... yes
checking whether posix_acl_release() is GPL-only... yes
checking whether set_cached_acl() is usable... yes
checking whether posix_acl_chmod exists... no
checking whether __posix_acl_chmod exists... yes
checking whether posix_acl_equiv_mode() wants umode_t... yes
checking whether posix_acl_valid() wants user namespace... yes
checking whether iops->permission() exists... yes
checking whether iops->permission() wants nameidata... no
checking whether iops->check_acl() exists... no
checking whether iops->check_acl() wants flags... no
checking whether iops->get_acl() exists... yes
checking whether iops->set_acl() exists... yes
checking whether iops->getattr() takes a path... yes
checking whether iops->getattr() takes a vfsmount... no
checking whether inode_set_flags() exists... yes
checking whether inode_set_iversion() exists... yes
checking whether uncached_acl_sentinel() exists... yes
checking whether sops->show_options() wants dentry... yes
checking whether file_inode() is available... yes
checking whether file_dentry() is available... yes
checking whether fops->fsync() wants... range
checking whether sops->evict_inode() exists... yes
checking whether sops->dirty_inode() wants flags... yes
checking whether sops->nr_cached_objects() exists... no
checking whether sops->free_cached_objects() exists... no
checking whether fops->fallocate() exists... yes
checking whether iops->fallocate() exists... no
checking whether fops->aio_fsync() exists... no
checking whether iops->create()/mkdir()/mknod() take umode_t... yes
checking whether iops->lookup() passes nameidata... no
checking whether iops->create() passes nameidata... no
checking whether iops->get_link() passes delayed... yes
checking whether i_op->tmpfile() exists... yes
checking whether iops->truncate_range() exists... no
checking whether dops->d_automount() exists... yes
checking whether eops->encode_fh() wants inode... yes
checking whether eops->commit_metadata() exists... yes
checking whether clear_inode() is available... yes
checking whether setattr_prepare() is available... yes
checking whether insert_inode_locked() is available... yes
checking whether d_make_root() is available... yes
checking whether d_obtain_alias() is available... yes
checking whether d_prune_aliases() is available... yes
checking whether d_set_d_op() is available... yes
checking whether dops->d_revalidate() takes struct nameidata... no
checking whether dentry uses const struct dentry_operations... yes
checking whether truncate_setsize() is available... yes
checking whether security_inode_init_security wants 6 args... no
checking whether security_inode_init_security wants callback... yes
checking whether fst->mount() exists... yes
checking whether super_block has s_shrink... no
checking whether shrink_control has nid... yes
checking whether super_block has s_instances list_head... no
checking whether super_block has s_d_op... yes
checking whether super_setup_bdi_name() exists... yes
checking whether set_nlink() is available... yes
checking whether elevator_change() is available... no
checking whether sget() wants 5 args... yes
checking whether lseek_execute() is available... no
checking whether fops->iterate_shared() is available... yes
checking whether fops->read/write_iter() are available... yes
checking whether new_sync_read/write() are available... no
checking whether generic_write_checks() takes kiocb... yes
checking whether kmap_atomic wants 1 args... yes
checking whether follow_down_one() is available... yes
checking whether make_request_fn() returns int... no
checking whether make_request_fn() returns void... no
checking whether make_request_fn() returns blk_qc_t... yes
checking whether 3 arg generic IO accounting symbols are available... no
checking whether 4 arg generic IO accounting symbols are available... yes
checking whether asm/fpu/api.h exists... no
checking whether i_(uid|gid)_(read|write) exist... yes
checking whether module_param_call() is hardened... yes
checking whether iops->rename() wants flags... yes
checking whether generic_setxattr() exists... no
checking whether current_time() exists... yes
checking whether global_node_page_state() exists... yes
checking whether global_zone_page_state() exists... yes
checking whether enum node_stat_item contains NR_FILE_PAGES... yes
checking whether enum node_stat_item contains NR_INACTIVE_ANON... yes
checking whether enum node_stat_item contains NR_INACTIVE_FILE... yes
checking whether enum node_stat_item contains NR_SLAB_RECLAIMABLE... yes
checking whether enum zone_stat_item contains NR_FILE_PAGES... no
checking whether enum zone_stat_item contains NR_INACTIVE_ANON... no
checking whether enum zone_stat_item contains NR_INACTIVE_FILE... no
checking whether enum zone_stat_item contains NR_SLAB_RECLAIMABLE... no
checking global_page_state enums are sane... yes
checking whether posix_acl has refcount_t... yes
checking whether ns_capable exists... yes
checking whether cred_t->user_ns exists... yes
checking whether kuid_has_mapping/kgid_has_mapping exist... yes
checking whether in_compat_syscall() is available... yes
checking whether assertion support will be enabled... no
checking whether debuginfo support will be forced... no
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating udev/Makefile
config.status: creating udev/rules.d/Makefile
config.status: creating etc/Makefile
config.status: creating etc/init.d/Makefile
config.status: creating etc/zfs/Makefile
config.status: creating etc/systemd/Makefile
config.status: creating etc/systemd/system/Makefile
config.status: creating etc/sudoers.d/Makefile
config.status: creating etc/modules-load.d/Makefile
config.status: creating man/Makefile
config.status: creating man/man1/Makefile
config.status: creating man/man5/Makefile
config.status: creating man/man8/Makefile
config.status: creating lib/Makefile
config.status: creating lib/libspl/Makefile
config.status: creating lib/libspl/asm-generic/Makefile
config.status: creating lib/libspl/asm-i386/Makefile
config.status: creating lib/libspl/asm-x86_64/Makefile
config.status: creating lib/libspl/include/Makefile
config.status: creating lib/libspl/include/ia32/Makefile
config.status: creating lib/libspl/include/ia32/sys/Makefile
config.status: creating lib/libspl/include/rpc/Makefile
config.status: creating lib/libspl/include/sys/Makefile
config.status: creating lib/libspl/include/sys/dktp/Makefile
config.status: creating lib/libspl/include/util/Makefile
config.status: creating lib/libavl/Makefile
config.status: creating lib/libefi/Makefile
config.status: creating lib/libicp/Makefile
config.status: creating lib/libnvpair/Makefile
config.status: creating lib/libunicode/Makefile
config.status: creating lib/libuutil/Makefile
config.status: creating lib/libzpool/Makefile
config.status: creating lib/libzfs/libzfs.pc
config.status: creating lib/libzfs/libzfs_core.pc
config.status: creating lib/libzfs/Makefile
config.status: creating lib/libzfs_core/Makefile
config.status: creating lib/libshare/Makefile
config.status: creating cmd/Makefile
config.status: creating cmd/zdb/Makefile
config.status: creating cmd/zhack/Makefile
config.status: creating cmd/zfs/Makefile
config.status: creating cmd/zinject/Makefile
config.status: creating cmd/zpool/Makefile
config.status: creating cmd/zstreamdump/Makefile
config.status: creating cmd/ztest/Makefile
config.status: creating cmd/zpios/Makefile
config.status: creating cmd/mount_zfs/Makefile
config.status: creating cmd/fsck_zfs/Makefile
config.status: creating cmd/zvol_id/Makefile
config.status: creating cmd/vdev_id/Makefile
config.status: creating cmd/arcstat/Makefile
config.status: creating cmd/dbufstat/Makefile
config.status: creating cmd/arc_summary/Makefile
config.status: creating cmd/zed/Makefile
config.status: creating cmd/raidz_test/Makefile
config.status: creating cmd/zgenhostid/Makefile
config.status: creating contrib/Makefile
config.status: creating contrib/bash_completion.d/Makefile
config.status: creating contrib/dracut/Makefile
config.status: creating contrib/dracut/02zfsexpandknowledge/Makefile
config.status: creating contrib/dracut/90zfs/Makefile
config.status: creating contrib/initramfs/Makefile
config.status: creating module/Makefile
config.status: creating module/avl/Makefile
config.status: creating module/nvpair/Makefile
config.status: creating module/unicode/Makefile
config.status: creating module/zcommon/Makefile
config.status: creating module/zfs/Makefile
config.status: creating module/zpios/Makefile
config.status: creating module/icp/Makefile
config.status: creating include/Makefile
config.status: creating include/linux/Makefile
config.status: creating include/sys/Makefile
config.status: creating include/sys/fs/Makefile
config.status: creating include/sys/fm/Makefile
config.status: creating include/sys/fm/fs/Makefile
config.status: creating include/sys/crypto/Makefile
config.status: creating include/sys/sysevent/Makefile
config.status: creating scripts/Makefile
config.status: creating scripts/zpios-profile/Makefile
config.status: creating scripts/zpios-test/Makefile
config.status: creating scripts/zpool-config/Makefile
config.status: creating scripts/common.sh
config.status: creating tests/Makefile
config.status: creating tests/test-runner/Makefile
config.status: creating tests/test-runner/cmd/Makefile
config.status: creating tests/test-runner/include/Makefile
config.status: creating tests/test-runner/man/Makefile
config.status: creating tests/runfiles/Makefile
config.status: creating tests/zfs-tests/Makefile
config.status: creating tests/zfs-tests/callbacks/Makefile
config.status: creating tests/zfs-tests/cmd/Makefile
config.status: creating tests/zfs-tests/cmd/chg_usr_exec/Makefile
config.status: creating tests/zfs-tests/cmd/user_ns_exec/Makefile
config.status: creating tests/zfs-tests/cmd/devname2devid/Makefile
config.status: creating tests/zfs-tests/cmd/dir_rd_update/Makefile
config.status: creating tests/zfs-tests/cmd/file_check/Makefile
config.status: creating tests/zfs-tests/cmd/file_trunc/Makefile
config.status: creating tests/zfs-tests/cmd/file_write/Makefile
config.status: creating tests/zfs-tests/cmd/largest_file/Makefile
config.status: creating tests/zfs-tests/cmd/mkbusy/Makefile
config.status: creating tests/zfs-tests/cmd/mkfile/Makefile
config.status: creating tests/zfs-tests/cmd/mkfiles/Makefile
config.status: creating tests/zfs-tests/cmd/mktree/Makefile
config.status: creating tests/zfs-tests/cmd/mmap_exec/Makefile
config.status: creating tests/zfs-tests/cmd/mmap_libaio/Makefile
config.status: creating tests/zfs-tests/cmd/mmapwrite/Makefile
config.status: creating tests/zfs-tests/cmd/randfree_file/Makefile
config.status: creating tests/zfs-tests/cmd/readmmap/Makefile
config.status: creating tests/zfs-tests/cmd/rename_dir/Makefile
config.status: creating tests/zfs-tests/cmd/rm_lnkcnt_zero_file/Makefile
config.status: creating tests/zfs-tests/cmd/threadsappend/Makefile
config.status: creating tests/zfs-tests/cmd/xattrtest/Makefile
config.status: creating tests/zfs-tests/include/Makefile
config.status: creating tests/zfs-tests/include/default.cfg
config.status: creating tests/zfs-tests/tests/Makefile
config.status: creating tests/zfs-tests/tests/functional/Makefile
config.status: creating tests/zfs-tests/tests/functional/acl/Makefile
config.status: creating tests/zfs-tests/tests/functional/acl/posix/Makefile
config.status: creating tests/zfs-tests/tests/functional/atime/Makefile
config.status: creating tests/zfs-tests/tests/functional/bootfs/Makefile
config.status: creating tests/zfs-tests/tests/functional/cache/Makefile
config.status: creating tests/zfs-tests/tests/functional/cachefile/Makefile
config.status: creating tests/zfs-tests/tests/functional/casenorm/Makefile
config.status: creating tests/zfs-tests/tests/functional/checksum/Makefile
config.status: creating tests/zfs-tests/tests/functional/chattr/Makefile
config.status: creating tests/zfs-tests/tests/functional/clean_mirror/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zdb/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zfs_clone/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zfs_copies/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zfs_create/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zfs_destroy/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zfs_get/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zfs_inherit/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zfs/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zfs_mount/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zfs_promote/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zfs_property/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zfs_receive/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zfs_rename/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zfs_reservation/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zfs_rollback/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zfs_send/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zfs_set/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zfs_share/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zfs_snapshot/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zfs_unmount/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zfs_unshare/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zfs_upgrade/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zpool_add/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zpool_attach/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zpool_clear/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zpool_create/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zpool_destroy/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zpool_detach/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zpool_expand/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zpool_export/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zpool_get/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zpool_history/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zpool_import/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zpool_labelclear/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zpool/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zpool_offline/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zpool_online/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zpool_remove/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zpool_replace/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zpool_scrub/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zpool_set/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zpool_status/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zpool_sync/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_root/zpool_upgrade/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_user/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_user/misc/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_user/zfs_list/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_user/zpool_iostat/Makefile
config.status: creating tests/zfs-tests/tests/functional/cli_user/zpool_list/Makefile
config.status: creating tests/zfs-tests/tests/functional/compression/Makefile
config.status: creating tests/zfs-tests/tests/functional/cp_files/Makefile
config.status: creating tests/zfs-tests/tests/functional/ctime/Makefile
config.status: creating tests/zfs-tests/tests/functional/delegate/Makefile
config.status: creating tests/zfs-tests/tests/functional/devices/Makefile
config.status: creating tests/zfs-tests/tests/functional/events/Makefile
config.status: creating tests/zfs-tests/tests/functional/exec/Makefile
config.status: creating tests/zfs-tests/tests/functional/fault/Makefile
config.status: creating tests/zfs-tests/tests/functional/features/async_destroy/Makefile
config.status: creating tests/zfs-tests/tests/functional/features/large_dnode/Makefile
config.status: creating tests/zfs-tests/tests/functional/features/Makefile
config.status: creating tests/zfs-tests/tests/functional/grow_pool/Makefile
config.status: creating tests/zfs-tests/tests/functional/grow_replicas/Makefile
config.status: creating tests/zfs-tests/tests/functional/history/Makefile
config.status: creating tests/zfs-tests/tests/functional/inheritance/Makefile
config.status: creating tests/zfs-tests/tests/functional/inuse/Makefile
config.status: creating tests/zfs-tests/tests/functional/kstat/Makefile
config.status: creating tests/zfs-tests/tests/functional/large_files/Makefile
config.status: creating tests/zfs-tests/tests/functional/largest_pool/Makefile
config.status: creating tests/zfs-tests/tests/functional/link_count/Makefile
config.status: creating tests/zfs-tests/tests/functional/libzfs/Makefile
config.status: creating tests/zfs-tests/tests/functional/migration/Makefile
config.status: creating tests/zfs-tests/tests/functional/mmap/Makefile
config.status: creating tests/zfs-tests/tests/functional/mmp/Makefile
config.status: creating tests/zfs-tests/tests/functional/mount/Makefile
config.status: creating tests/zfs-tests/tests/functional/mv_files/Makefile
config.status: creating tests/zfs-tests/tests/functional/nestedfs/Makefile
config.status: creating tests/zfs-tests/tests/functional/no_space/Makefile
config.status: creating tests/zfs-tests/tests/functional/nopwrite/Makefile
config.status: creating tests/zfs-tests/tests/functional/online_offline/Makefile
config.status: creating tests/zfs-tests/tests/functional/pool_names/Makefile
config.status: creating tests/zfs-tests/tests/functional/poolversion/Makefile
config.status: creating tests/zfs-tests/tests/functional/privilege/Makefile
config.status: creating tests/zfs-tests/tests/functional/quota/Makefile
config.status: creating tests/zfs-tests/tests/functional/raidz/Makefile
config.status: creating tests/zfs-tests/tests/functional/redundancy/Makefile
config.status: creating tests/zfs-tests/tests/functional/refquota/Makefile
config.status: creating tests/zfs-tests/tests/functional/refreserv/Makefile
config.status: creating tests/zfs-tests/tests/functional/rename_dirs/Makefile
config.status: creating tests/zfs-tests/tests/functional/replacement/Makefile
config.status: creating tests/zfs-tests/tests/functional/reservation/Makefile
config.status: creating tests/zfs-tests/tests/functional/rootpool/Makefile
config.status: creating tests/zfs-tests/tests/functional/rsend/Makefile
config.status: creating tests/zfs-tests/tests/functional/scrub_mirror/Makefile
config.status: creating tests/zfs-tests/tests/functional/slog/Makefile
config.status: creating tests/zfs-tests/tests/functional/snapshot/Makefile
config.status: creating tests/zfs-tests/tests/functional/snapused/Makefile
config.status: creating tests/zfs-tests/tests/functional/sparse/Makefile
config.status: creating tests/zfs-tests/tests/functional/threadsappend/Makefile
config.status: creating tests/zfs-tests/tests/functional/tmpfile/Makefile
config.status: creating tests/zfs-tests/tests/functional/truncate/Makefile
config.status: creating tests/zfs-tests/tests/functional/user_namespace/Makefile
config.status: creating tests/zfs-tests/tests/functional/userquota/Makefile
config.status: creating tests/zfs-tests/tests/functional/upgrade/Makefile
config.status: creating tests/zfs-tests/tests/functional/vdev_zaps/Makefile
config.status: creating tests/zfs-tests/tests/functional/write_dirs/Makefile
config.status: creating tests/zfs-tests/tests/functional/xattr/Makefile
config.status: creating tests/zfs-tests/tests/functional/zvol/Makefile
config.status: creating tests/zfs-tests/tests/functional/zvol/zvol_cli/Makefile
config.status: creating tests/zfs-tests/tests/functional/zvol/zvol_ENOSPC/Makefile
config.status: creating tests/zfs-tests/tests/functional/zvol/zvol_misc/Makefile
config.status: creating tests/zfs-tests/tests/functional/zvol/zvol_swap/Makefile
config.status: creating tests/zfs-tests/tests/perf/Makefile
config.status: creating tests/zfs-tests/tests/perf/fio/Makefile
config.status: creating tests/zfs-tests/tests/perf/regression/Makefile
config.status: creating tests/zfs-tests/tests/perf/scripts/Makefile
config.status: creating tests/zfs-tests/tests/stress/Makefile
config.status: creating rpm/Makefile
config.status: creating rpm/redhat/Makefile
config.status: creating rpm/redhat/zfs.spec
config.status: creating rpm/redhat/zfs-kmod.spec
config.status: creating rpm/redhat/zfs-dkms.spec
config.status: creating rpm/generic/Makefile
config.status: creating rpm/generic/zfs.spec
config.status: creating rpm/generic/zfs-kmod.spec
config.status: creating rpm/generic/zfs-dkms.spec
config.status: creating zfs-script-config.sh
config.status: creating zfs.release
config.status: creating zfs_config.h
config.status: executing depfiles commands
config.status: executing libtool commands
building
build flags: -j1 -l1 SHELL=/nix/store/b9p787yqaqi313l9rr0491igjwyzqfmw-bash-4.4-p23/bin/bash
make  all-recursive
make[1]: Entering directory '/build/source'
Making all in include
make[2]: Entering directory '/build/source/include'
Making all in linux
make[3]: Entering directory '/build/source/include/linux'
make[3]: Nothing to be done for 'all'.
make[3]: Leaving directory '/build/source/include/linux'
Making all in sys
make[3]: Entering directory '/build/source/include/sys'
Making all in fm
make[4]: Entering directory '/build/source/include/sys/fm'
Making all in fs
make[5]: Entering directory '/build/source/include/sys/fm/fs'
make[5]: Nothing to be done for 'all'.
make[5]: Leaving directory '/build/source/include/sys/fm/fs'
make[5]: Entering directory '/build/source/include/sys/fm'
make[5]: Nothing to be done for 'all-am'.
make[5]: Leaving directory '/build/source/include/sys/fm'
make[4]: Leaving directory '/build/source/include/sys/fm'
Making all in fs
make[4]: Entering directory '/build/source/include/sys/fs'
make[4]: Nothing to be done for 'all'.
make[4]: Leaving directory '/build/source/include/sys/fs'
Making all in crypto
make[4]: Entering directory '/build/source/include/sys/crypto'
make[4]: Nothing to be done for 'all'.
make[4]: Leaving directory '/build/source/include/sys/crypto'
Making all in sysevent
make[4]: Entering directory '/build/source/include/sys/sysevent'
make[4]: Nothing to be done for 'all'.
make[4]: Leaving directory '/build/source/include/sys/sysevent'
make[4]: Entering directory '/build/source/include/sys'
make[4]: Nothing to be done for 'all-am'.
make[4]: Leaving directory '/build/source/include/sys'
make[3]: Leaving directory '/build/source/include/sys'
make[3]: Entering directory '/build/source/include'
make[3]: Nothing to be done for 'all-am'.
make[3]: Leaving directory '/build/source/include'
make[2]: Leaving directory '/build/source/include'
Making all in rpm
make[2]: Entering directory '/build/source/rpm'
Making all in generic
make[3]: Entering directory '/build/source/rpm/generic'
make[3]: Nothing to be done for 'all'.
make[3]: Leaving directory '/build/source/rpm/generic'
Making all in redhat
make[3]: Entering directory '/build/source/rpm/redhat'
make[3]: Nothing to be done for 'all'.
make[3]: Leaving directory '/build/source/rpm/redhat'
make[3]: Entering directory '/build/source/rpm'
make[3]: Nothing to be done for 'all-am'.
make[3]: Leaving directory '/build/source/rpm'
make[2]: Leaving directory '/build/source/rpm'
Making all in module
make[2]: Entering directory '/build/source/module'
list='icp'; for targetdir in $list; do \
        make -C $targetdir; \
done
make[3]: Entering directory '/build/source/module/icp'
mkdir -p api core spi io os algs algs/aes algs/edonr algs/modes algs/sha1 algs/sha2 algs/skein asm-x86_64 asm-x86_64/aes asm-x86_64/modes asm-x86_64/sha1 asm-x86_64/sha2 asm-i386 asm-generic
make[3]: Leaving directory '/build/source/module/icp'
chmod +w Module.symvers
make -C /nix/store/q6d50yz94bprkymakpb100cwpl6c87xb-linux-4.19.38-dev/lib/modules/4.19.38/build SUBDIRS=`pwd`  O=/nix/store/q6d50yz94bprkymakpb100cwpl6c87xb-linux-4.19.38-dev/lib/modules/4.19.38/build CONFIG_ZFS=m modules
make[3]: Entering directory '/nix/store/q6d50yz94bprkymakpb100cwpl6c87xb-linux-4.19.38-dev/lib/modules/4.19.38/build'
  CC [M]  /build/source/module/avl/avl.o
  LD [M]  /build/source/module/avl/zavl.o
  CC [M]  /build/source/module/icp/illumos-crypto.o
  CC [M]  /build/source/module/icp/api/kcf_cipher.o
  CC [M]  /build/source/module/icp/api/kcf_digest.o
  CC [M]  /build/source/module/icp/api/kcf_mac.o
  CC [M]  /build/source/module/icp/api/kcf_miscapi.o
  CC [M]  /build/source/module/icp/api/kcf_ctxops.o
  CC [M]  /build/source/module/icp/core/kcf_callprov.o
  CC [M]  /build/source/module/icp/core/kcf_prov_tabs.o
  CC [M]  /build/source/module/icp/core/kcf_sched.o
  CC [M]  /build/source/module/icp/core/kcf_mech_tabs.o
  CC [M]  /build/source/module/icp/core/kcf_prov_lib.o
  CC [M]  /build/source/module/icp/spi/kcf_spi.o
  CC [M]  /build/source/module/icp/io/aes.o
  CC [M]  /build/source/module/icp/io/edonr_mod.o
  CC [M]  /build/source/module/icp/io/sha1_mod.o
  CC [M]  /build/source/module/icp/io/sha2_mod.o
  CC [M]  /build/source/module/icp/io/skein_mod.o
  CC [M]  /build/source/module/icp/os/modhash.o
  CC [M]  /build/source/module/icp/os/modconf.o
  CC [M]  /build/source/module/icp/algs/modes/cbc.o
  CC [M]  /build/source/module/icp/algs/modes/ccm.o
  CC [M]  /build/source/module/icp/algs/modes/ctr.o
  CC [M]  /build/source/module/icp/algs/modes/ecb.o
  CC [M]  /build/source/module/icp/algs/modes/gcm.o
In file included from /build/source/module/icp/algs/modes/gcm.c:26:0:
/build/source/include/linux/simd_x86.h:98:10: fatal error: asm/i387.h: No such file or directory
 #include <asm/i387.h>
          ^~~~~~~~~~~~
compilation terminated.
make[7]: *** [/nix/store/q6d50yz94bprkymakpb100cwpl6c87xb-linux-4.19.38-dev/lib/modules/4.19.38/source/scripts/Makefile.build:304: /build/source/module/icp/algs/modes/gcm.o] Error 1
make[6]: *** [/nix/store/q6d50yz94bprkymakpb100cwpl6c87xb-linux-4.19.38-dev/lib/modules/4.19.38/source/scripts/Makefile.build:544: /build/source/module/icp] Error 2
make[5]: *** [/nix/store/q6d50yz94bprkymakpb100cwpl6c87xb-linux-4.19.38-dev/lib/modules/4.19.38/source/Makefile:1524: _module_/build/source/module] Error 2
make[4]: *** [Makefile:146: sub-make] Error 2
make[3]: *** [Makefile:24: __sub-make] Error 2
make[3]: Leaving directory '/nix/store/q6d50yz94bprkymakpb100cwpl6c87xb-linux-4.19.38-dev/lib/modules/4.19.38/build'
make[2]: *** [Makefile:29: modules] Error 2
make[2]: Leaving directory '/build/source/module'
make[1]: *** [Makefile:739: all-recursive] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:608: all] Error 2
builder for '/nix/store/2fk59rcy34fshcymysa8jb0xi5zmvhds-zfs-kernel-0.7.12-4.19.38.drv' failed with exit code 2
cannot build derivation '/nix/store/hs6nrrncrnhjzbbjgmalb1429mjaqxal-kernel-modules.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6xs4g4i9nc2xwvbi0znqrl0mn4x5va4y-nixos-system-fedora-18.09.2548.f2132308c45.drv': 1 dependencies couldn't be built
error: build of '/nix/store/6xs4g4i9nc2xwvbi0znqrl0mn4x5va4y-nixos-system-fedora-18.09.2548.f2132308c45.drv' failed

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60907
