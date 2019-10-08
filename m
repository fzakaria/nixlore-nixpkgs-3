From: "vvs-" <vvs-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hibernate acts the same as shut down
Date: Tue, 08 Oct 2019 18:34:05 +0000
Message-ID: <70548.c539645016@nixpkgs.nixlore.dev>
In-Reply-To: <70548@nixpkgs.nixlore.dev>
References: <70548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70548#issuecomment-539645016
X-GitHub-Login: vvs-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the snippet from stage-1-init.sh which supposed to restore from hibernated image:
```
if test -e /sys/power/resume -a -e /sys/power/disk; then
    if test -n "" && waitDevice ""; then
        resumeDev=""
        resumeInfo="$(udevadm info -q property "$resumeDev" )"
    else
        for sd in /dev/disk/by-uuid/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx; do
            # Try to detect resume device. According to Ubuntu bug:
            # https://bugs.launchpad.net/ubuntu/+source/pm-utils/+bug/923326/comments/1
            # when there are multiple swap devices, we can't know where the hibernate
            # image will reside. We can check all of them for swsuspend blkid.
            if waitDevice "$sd"; then
                resumeInfo="$(udevadm info -q property "$sd")"
                if [ "$(echo "$resumeInfo" | sed -n 's/^ID_FS_TYPE=//p')" = "swsuspend" ]; then
                    resumeDev="$sd"
                    break
                fi
            fi
        done
    fi
    if test -n "$resumeDev"; then
        resumeMajor="$(echo "$resumeInfo" | sed -n 's/^MAJOR=//p')"
        resumeMinor="$(echo "$resumeInfo" | sed -n 's/^MINOR=//p')"
        echo "$resumeMajor:$resumeMinor" > /sys/power/resume 2> /dev/null || echo "failed to resume..."
    fi
fi
```
It should print a message on the console if something went wrong. Did you see it? Can you confirm that uuid above (which was replaced by x's here) is correct and corresponds to your swap?
