From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alsa-lib looking for plugin .so in the wong derivation
Date: Mon, 11 Mar 2019 03:39:04 +0000
Message-ID: <6860.c471394001@nixpkgs.nixlore.dev>
In-Reply-To: <6860@nixpkgs.nixlore.dev>
References: <6860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6860#issuecomment-471394001
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found a workaround in Guix manual https://www.gnu.org/software/guix/manual/en/html_node/Sound-Services.html
1. Install alsaPlugins
2. Add the following lines to ~/.asoundrc or `sound.extraConfig`
```
pcm_type.jack {
  lib "/run/current-system/sw/lib/alsa-lib/libasound_module_pcm_jack.so"
}
```
