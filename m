From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxc and taskwarrior use deprecated 'have' command from bash-completion package
Date: Fri, 01 Jan 2016 13:56:52 +0000
Message-ID: <9616.c168308673@nixpkgs.nixlore.dev>
In-Reply-To: <9616@nixpkgs.nixlore.dev>
References: <9616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9616#issuecomment-168308673
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti: Nothing special in my ~/.bashrc, but looking into my nix store I found that lxc and/or grub might be to blame:
```
$ grep -r "\<have\>" /nix/store/*/etc/bash_completion.d | grep -v "#"
/nix/store/0mdm2ssw4wik0ywcbwcwcrl82rvwa5rd-grub-2.x-2015-07-27/etc/bash_completion.d/grub:have()
/nix/store/0mdm2ssw4wik0ywcbwcwcrl82rvwa5rd-grub-2.x-2015-07-27/etc/bash_completion.d/grub:    unset -v have
/nix/store/0mdm2ssw4wik0ywcbwcwcrl82rvwa5rd-grub-2.x-2015-07-27/etc/bash_completion.d/grub:    _have $1 && have=yes
/nix/store/0mdm2ssw4wik0ywcbwcwcrl82rvwa5rd-grub-2.x-2015-07-27/etc/bash_completion.d/grub:have ${__grub_set_default_program} && \
/nix/store/0mdm2ssw4wik0ywcbwcwcrl82rvwa5rd-grub-2.x-2015-07-27/etc/bash_completion.d/grub:have ${__grub_reboot_program} && \
/nix/store/0mdm2ssw4wik0ywcbwcwcrl82rvwa5rd-grub-2.x-2015-07-27/etc/bash_completion.d/grub:have ${__grub_editenv_program} && \
/nix/store/0mdm2ssw4wik0ywcbwcwcrl82rvwa5rd-grub-2.x-2015-07-27/etc/bash_completion.d/grub:have ${__grub_mkconfig_program} && \
/nix/store/0mdm2ssw4wik0ywcbwcwcrl82rvwa5rd-grub-2.x-2015-07-27/etc/bash_completion.d/grub:have ${__grub_bios_setup_program} && \
/nix/store/0mdm2ssw4wik0ywcbwcwcrl82rvwa5rd-grub-2.x-2015-07-27/etc/bash_completion.d/grub:have ${__grub_sparc64_setup_program} && \
/nix/store/0mdm2ssw4wik0ywcbwcwcrl82rvwa5rd-grub-2.x-2015-07-27/etc/bash_completion.d/grub:have ${__grub_install_program} && \
/nix/store/0mdm2ssw4wik0ywcbwcwcrl82rvwa5rd-grub-2.x-2015-07-27/etc/bash_completion.d/grub:have ${__grub_mkfont_program} && \
/nix/store/0mdm2ssw4wik0ywcbwcwcrl82rvwa5rd-grub-2.x-2015-07-27/etc/bash_completion.d/grub:have ${__grub_mkrescue_program} && \
/nix/store/0mdm2ssw4wik0ywcbwcwcrl82rvwa5rd-grub-2.x-2015-07-27/etc/bash_completion.d/grub:have ${__grub_mkimage_program} && \
/nix/store/0mdm2ssw4wik0ywcbwcwcrl82rvwa5rd-grub-2.x-2015-07-27/etc/bash_completion.d/grub:have ${__grub_mkpasswd_pbkdf2_program} && \
/nix/store/0mdm2ssw4wik0ywcbwcwcrl82rvwa5rd-grub-2.x-2015-07-27/etc/bash_completion.d/grub:have ${__grub_probe_program} && \
/nix/store/0mdm2ssw4wik0ywcbwcwcrl82rvwa5rd-grub-2.x-2015-07-27/etc/bash_completion.d/grub:have ${__grub_script_check_program} && \
/nix/store/0mdm2ssw4wik0ywcbwcwcrl82rvwa5rd-grub-2.x-2015-07-27/etc/bash_completion.d/grub:unset -f have
/nix/store/8lwpl7khydylg5w9z36kpc26vrxbq06b-grub-2.x-2015-07-27/etc/bash_completion.d/grub:have()
/nix/store/8lwpl7khydylg5w9z36kpc26vrxbq06b-grub-2.x-2015-07-27/etc/bash_completion.d/grub:    unset -v have
/nix/store/8lwpl7khydylg5w9z36kpc26vrxbq06b-grub-2.x-2015-07-27/etc/bash_completion.d/grub:    _have $1 && have=yes
/nix/store/8lwpl7khydylg5w9z36kpc26vrxbq06b-grub-2.x-2015-07-27/etc/bash_completion.d/grub:have ${__grub_set_default_program} && \
/nix/store/8lwpl7khydylg5w9z36kpc26vrxbq06b-grub-2.x-2015-07-27/etc/bash_completion.d/grub:have ${__grub_reboot_program} && \
/nix/store/8lwpl7khydylg5w9z36kpc26vrxbq06b-grub-2.x-2015-07-27/etc/bash_completion.d/grub:have ${__grub_editenv_program} && \
/nix/store/8lwpl7khydylg5w9z36kpc26vrxbq06b-grub-2.x-2015-07-27/etc/bash_completion.d/grub:have ${__grub_mkconfig_program} && \
/nix/store/8lwpl7khydylg5w9z36kpc26vrxbq06b-grub-2.x-2015-07-27/etc/bash_completion.d/grub:have ${__grub_bios_setup_program} && \
/nix/store/8lwpl7khydylg5w9z36kpc26vrxbq06b-grub-2.x-2015-07-27/etc/bash_completion.d/grub:have ${__grub_sparc64_setup_program} && \
/nix/store/8lwpl7khydylg5w9z36kpc26vrxbq06b-grub-2.x-2015-07-27/etc/bash_completion.d/grub:have ${__grub_install_program} && \
/nix/store/8lwpl7khydylg5w9z36kpc26vrxbq06b-grub-2.x-2015-07-27/etc/bash_completion.d/grub:have ${__grub_mkfont_program} && \
/nix/store/8lwpl7khydylg5w9z36kpc26vrxbq06b-grub-2.x-2015-07-27/etc/bash_completion.d/grub:have ${__grub_mkrescue_program} && \
/nix/store/8lwpl7khydylg5w9z36kpc26vrxbq06b-grub-2.x-2015-07-27/etc/bash_completion.d/grub:have ${__grub_mkimage_program} && \
/nix/store/8lwpl7khydylg5w9z36kpc26vrxbq06b-grub-2.x-2015-07-27/etc/bash_completion.d/grub:have ${__grub_mkpasswd_pbkdf2_program} && \
/nix/store/8lwpl7khydylg5w9z36kpc26vrxbq06b-grub-2.x-2015-07-27/etc/bash_completion.d/grub:have ${__grub_probe_program} && \
/nix/store/8lwpl7khydylg5w9z36kpc26vrxbq06b-grub-2.x-2015-07-27/etc/bash_completion.d/grub:have ${__grub_script_check_program} && \
/nix/store/8lwpl7khydylg5w9z36kpc26vrxbq06b-grub-2.x-2015-07-27/etc/bash_completion.d/grub:unset -f have
/nix/store/gyxynjddasmczi8mncl6ddv0x2lc48yi-lxc-1.1.3/etc/bash_completion.d/lxc:have lxc-start && {
/nix/store/p0npd5qbmb30myvxzaaj0p529xd9q9bf-lxc-1.1.3/etc/bash_completion.d/lxc:have lxc-start && {
```
I guess those packages need the same treatment as bumblebee got in 28d2ac416eb64426643d3915db81365ecae0d912.
