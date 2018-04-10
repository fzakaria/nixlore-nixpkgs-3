From: "pedrolcl" <pedrolcl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: vmpk: 0.5.1 -> 0.6.2
Date: Tue, 10 Apr 2018 18:59:25 +0000
Message-ID: <33491.c380211196@nixpkgs.nixlore.dev>
In-Reply-To: <33491@nixpkgs.nixlore.dev>
References: <33491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33491#issuecomment-380211196
X-GitHub-Login: pedrolcl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is not unexpected. It means that there was no crash at all. The program simply ended quickly and unceremoniously. You could only see a splash window very briefly. That happens when vmpk could not find any drumstick plugin. To confirm this theory, please run vmpk again from a bash prompt, and then test the value of "$?":

$ vmpk
...
$ echo $?
1

The exit code 1 means that it was not possible to load an output plugin for drumstick-rt. The success exit code is 0 as usual. You may say that in case of errors, there should be an error message as well. Yes, you are right. Patches are welcome!

Well, here is a workaround already mentioned in another message. First, please locate where the drumstick plugins are in your system:

$ find / -name libdrumstick-rt-*.so
/usr/plugins/drumstick/libdrumstick-rt-oss-in.so
/usr/plugins/drumstick/libdrumstick-rt-net-in.so
/usr/plugins/drumstick/libdrumstick-rt-eassynth.so
/usr/plugins/drumstick/libdrumstick-rt-alsa-in.so
/usr/plugins/drumstick/libdrumstick-rt-net-out.so
/usr/plugins/drumstick/libdrumstick-rt-alsa-out.so
/usr/plugins/drumstick/libdrumstick-rt-oss-out.so

Now define an environment variable pointing to the plugins directory:
$ export DRUMSTICKRT=/usr/plugins/drumstick

And run vmpk again. If you succeeded, then please tell the drumstick package maintainer that it needs  to be fixed. Or maybe nixos is incompatible with it.

Regards,
Pedro
