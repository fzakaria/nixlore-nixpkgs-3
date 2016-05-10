From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot start Dropbox due to missing libXert
Date: Tue, 10 May 2016 12:07:01 +0000
Message-ID: <15356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15356
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When running Dropbox, it crashes immediately. The log reports:
```
bn.BUILD_KEY: Dropbox
bn.VERSION: 3.18.1
bn.DROPBOXEXT_VERSION: failed
bn.is_frozen: True
pid: 16674
ppid: 1
ppid exe: failed
uid: 1000
user_info: pwd.struct_passwd(pw_name='x', pw_passwd='x', pw_uid=1000, pw_gid=100, pw_gecos='', pw_dir='x', pw_shell='/nix/store/gvkwh9f2y9pqvcrb0bf8mnn2f2zz3kbz-zsh-5.2/bin/zsh')
effective_user_info: pwd.struct_passwd(pw_name='x', pw_passwd='x', pw_uid=1000, pw_gid=100, pw_gecos='', pw_dir='x', pw_shell='/nix/store/gvkwh9f2y9pqvcrb0bf8mnn2f2zz3kbz-zsh-5.2/bin/zsh')
euid: 1000
gid: 100
egid: 100
group_info: grp.struct_group(gr_name='users', gr_passwd='x', gr_gid=100, gr_mem=[])
effective_group_info: grp.struct_group(gr_name='users', gr_passwd='x', gr_gid=100, gr_mem=[])
LD_LIBRARY_PATH: u'/nix/store/k9dsfqpnwpr9gkagd360ml4n4w8cs9y0-dbus-libs-1.8.20/lib:/nix/store/d2ljpb414jpmzik3cvl0xlmr5m4aggp7-gcc-5.3.0/lib:/nix/store/3zl5q5g3dn5iagiwm7za4y85nkrrnhnm-glib-2.46.2/lib:/nix/store/r02vp0hcljp0w7lsnfk92084spy4zhmg-libdrm-2.4.66/lib:/nix/store/2jfh3bhwrmxf2g6509paa6byjx6br403-libffi-3.2.1/lib:/nix/store/5ldi2qjv853fj21a9528jsc1g3x8yyz1-libICE-1.0.9/lib:/nix/store/0bb5f6z0f2lwrba33g3s65y5czvvxhf1-libSM-1.2.2/lib:/nix/store/z2xzc4jir0ms6c3sb761rhif4fdvm7ma-libX11-1.6.3/lib:/nix/store/yivq9daywh9nyhx7c1mh7a86wpy7rk91-libXmu-1.1.2/lib:/nix/store/8h7w4f5ynsd32nlg56yzwqbn8j2262aw-ncurses-5.9/lib:/nix/store/iwq1cxakyb656zpvbs1wc0xcx34iwq78-popt-1.16/lib:/nix/store/qhzcrlyb68yli2hjazh6mbs17kysa524-qtbase-5.4.2/lib:/nix/store/gpxj52s356vg8q6p1gzcfxkyfhqs0fh6-qtdeclarative-5.4.2/lib:/nix/store/zsf659wp419i7wmrnhqn4560bgvgisc4-qtwebkit-5.4.2/lib:/nix/store/57hdkfyzzig17mjxn19xdyiafv7xfq0y-zlib-1.2.8/lib:/nix/store/yp7psyb1j7p54vza6x8izmw00lsfhb8k-dropbox-3.12.6/opt/dropbox:/run/opengl-driver/lib:/run/opengl-driver-32/lib'
cwd: '/'
     real_path='/'
                mode=040755     uid=0   gid=0
     parent     mode=040755     uid=0   gid=0
HOME: u'x'
appdata: u'/home/ollie/.dropbox/instance1'
         real_path=u'/home/ollie/.dropbox/instance1'
                mode=040700     uid=1000        gid=100
         parent mode=040700     uid=1000        gid=100
dropbox_path: u'/home/ollie/Dropbox'
              real_path=u'/home/ollie/Dropbox'
                        mode=040700     uid=1000        gid=100
              parent    mode=040700     uid=1000        gid=100
sys_executable: '/home/ollie/.dropbox-dist/dropbox-lnx.x86_64-3.18.1/dropbox'
                real_path='/home/ollie/.dropbox-dist/dropbox-lnx.x86_64-3.18.1/dropbox'
                        mode=0100755    uid=1000        gid=100
                parent  mode=040755     uid=1000        gid=100
trace.__file__: '/home/ollie/.dropbox-dist/dropbox-lnx.x86_64-3.18.1/library.zip/dropbox/client/ui/common/boot_error.pyc'
                real_path='/home/ollie/.dropbox-dist/dropbox-lnx.x86_64-3.18.1/library.zip/dropbox/client/ui/common/boot_error.pyc'
                        not found
                parent  not found
tempdir: '/tmp'
         real_path='/tmp'
                mode=041777     uid=0   gid=0
         parent mode=040755     uid=0   gid=0
Traceback (most recent call last):
  File "dropbox/client/main.py", line 5053, in main_startup
  File "dropbox/client/main.py", line 2214, in run
  File "ui/common/uikit.py", line 419, in create_ui_kit
  File "dropbox/client/ui/qt/__init__.py", line 28, in <module>
  File "PyQt5/QtWidgets.py", line 14, in <module>
ImportError: libXext.so.6: cannot open shared object file: No such file or directory
```
### Steps to reproduce
```
nix-env -iA dropbox -f ~/nixpkgs/default.nix
dropbox
```
## Technical details
- System: `16.03.678.2597f52`
- Nix version: `nix-env (Nix) 1.11.2`
- Nixpkgs version: Git revision 173728069b3c273afa176b0ed8733725b61ada6d

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15356
