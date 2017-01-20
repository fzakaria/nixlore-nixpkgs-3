From: "pfy" <pfy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-nspawn does not work with debootstrap created systems
Date: Fri, 20 Jan 2017 19:41:02 +0000
Message-ID: <20116.c274161326@nixpkgs.nixlore.dev>
In-Reply-To: <20116@nixpkgs.nixlore.dev>
References: <20116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20116#issuecomment-274161326
X-GitHub-Login: pfy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i had the same problem on a debian in debian systemd-nspawn. (i landed here via google)
The error message comes from systemd in the systemd-nspawn container.

core/main.c
```
if (arg_running_as == SYSTEMD_SYSTEM &&
            arg_action == ACTION_RUN &&
            running_in_chroot() > 0) {
                log_error("Cannot be run in a chroot() environment.");
                goto finish;
        }
```
shared/util.c
```
int running_in_chroot(void) {
        int ret;

        ret = files_same("/proc/1/root", "/");
        if (ret < 0)
                return ret;

        return ret == 0;
}
```
My problem was that the proc filesystem was mounted in the root directory of the container system.. I think deboostrap might let proc mounted in the destination. The fix is as simple as unmount the proc filesystem there.
```
umount ./DebianJessie/proc
````

Hopefully the next guy doesn't spend a couple of hours to find out whats wrong.
