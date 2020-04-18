From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alsa-lib looking for plugin .so in the wong derivation
Date: Sat, 18 Apr 2020 15:27:33 +0000
Message-ID: <6860.c615889741@nixpkgs.nixlore.dev>
In-Reply-To: <6860@nixpkgs.nixlore.dev>
References: <6860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6860#issuecomment-615889741
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirelagin i guess it is still here [alsa-plugin-conf-multilib.patch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/alsa-lib/alsa-plugin-conf-multilib.patch) (somehow :)) but it is doing nothing for loading rate converters since they are neither loaded through patched `snd_ctl_open_conf` from `src/control/control.c` nor through `snd_pcm_open_conf` from `src/pcm/pcm.c` but through `rate_open_func` from [src/pcm/pcm_rate.c](https://git.alsa-project.org/?p=alsa-lib.git;a=blob;f=src/pcm/pcm_rate.c#l1264) 

But yes, now that i reread your comment, that way of telling alsa where to find libs is gone.
