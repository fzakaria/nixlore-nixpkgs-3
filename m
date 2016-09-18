From: "lapp0" <lapp0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Losing audio on the host when VirtualBox is installed
Date: Sun, 18 Sep 2016 22:04:36 +0000
Message-ID: <15005.c247883912@nixpkgs.nixlore.dev>
In-Reply-To: <15005@nixpkgs.nixlore.dev>
References: <15005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15005#issuecomment-247883912
X-GitHub-Login: lapp0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue Thinkpad T560

```
cat /proc/modules | grep snd
snd_seq_dummy 1403 2 - Live 0x0000000000000000
snd_seq 50009 7 snd_seq_dummy, Live 0x0000000000000000
snd_seq_device 3496 1 snd_seq, Live 0x0000000000000000
snd_hda_intel 24293 0 - Live 0x0000000000000000
snd_hda_codec 85446 1 snd_hda_intel, Live 0x0000000000000000
snd_hwdep 6186 1 snd_hda_codec, Live 0x0000000000000000
snd_soc_skl 23957 0 - Live 0x0000000000000000
snd_soc_skl_ipc 13432 1 snd_soc_skl, Live 0x0000000000000000
snd_soc_sst_ipc 4062 1 snd_soc_skl_ipc, Live 0x0000000000000000
snd_soc_sst_dsp 25938 1 snd_soc_skl_ipc, Live 0x0000000000000000
dw_dmac_core 14833 1 snd_soc_sst_dsp, Live 0x0000000000000000
snd_hda_ext_core 9675 1 snd_soc_skl, Live 0x0000000000000000
snd_hda_core 39723 4 snd_hda_intel,snd_hda_codec,snd_soc_skl,snd_hda_ext_core, Live 0x0000000000000000
snd_soc_core 150531 1 snd_soc_skl, Live 0x0000000000000000
snd_pcm_oss 37312 0 - Live 0x0000000000000000
snd_mixer_oss 14190 1 snd_pcm_oss, Live 0x0000000000000000
snd_compress 7211 1 snd_soc_core, Live 0x0000000000000000
ac97_bus 1630 1 snd_soc_core, Live 0x0000000000000000
snd_pcm_dmaengine 3566 1 snd_soc_core, Live 0x0000000000000000
snd_pcm 80652 8 snd_hda_intel,snd_hda_codec,snd_soc_skl,snd_hda_ext_core,snd_hda_core,snd_soc_core,snd_pcm_oss,snd_pcm_dmaengine, Live 0x0000000000000000
snd_timer 20425 2 snd_seq,snd_pcm, Live 0x0000000000000000
snd 59636 14 snd_seq,snd_seq_device,snd_hda_intel,snd_hda_codec,snd_hwdep,snd_soc_core,snd_pcm_oss,snd_mixer_oss,snd_compress,snd_pcm,snd_timer,thinkpad_acpi, Live 0x0000000000000000
soundcore 5475 1 snd, Live 0x0000000000000000

```

Let me know what other data I can provide.
