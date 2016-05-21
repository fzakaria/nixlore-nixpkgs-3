From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Losing audio on the host when VirtualBox is installed
Date: Sat, 21 May 2016 10:23:04 +0000
Message-ID: <15005.c220770293@nixpkgs.nixlore.dev>
In-Reply-To: <15005@nixpkgs.nixlore.dev>
References: <15005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15005#issuecomment-220770293
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the diff of `lsmod`:

``` diff
--- broken/lsmod.sorted 2016-05-21 11:16:36.271596859 +0100
+++ working/lsmod.sorted    2016-05-21 11:16:42.487651429 +0100
@@ -32,6 +32,7 @@
 cryptd                  8714  3 aesni_intel,ablk_helper
 dcdbas                  5639  1 dell_laptop
 dell_laptop            14492  0
+dell_led                2708  1
 dell_wmi                2434  0
 dm_crypt               18570  1
 dm_mod                 88592  3 dm_crypt
@@ -58,7 +59,7 @@
 i2c_designware_platform     4178  0
 i2c_hid                11523  0
 i8042                  14260  2 libps2,dell_laptop
-i915                 1120694  8
+i915                 1120694  9
 idma64                  7024  0
 industrialio           39089  2 acpi_als,kfifo_buf
 input_leds              3086  0
@@ -81,14 +82,14 @@
 iptable_raw             1516  1
 ip_tables              16280  2 iptable_filter,iptable_raw
 ipt_rpfilter            2036  1
-ipv6                  322848  39 ip6t_rpfilter,nf_defrag_ipv6,nf_conntrack_ipv6
+ipv6                  322848  55 ip6t_rpfilter,nf_defrag_ipv6,nf_conntrack_ipv6
 irqbypass               2872  1 kvm
 jbd2                   79947  1 ext4
 joydev                 10215  0
 kfifo_buf               2935  1 acpi_als
 kvm                   441701  1 kvm_intel
 kvm_intel             157008  0
-led_class               4231  2 dell_laptop,input_leds
+led_class               4231  3 dell_led,dell_laptop,input_leds
 libahci                22013  1 ahci
 libata                185794  2 ahci,libahci
 libps2                  4547  1 atkbd
@@ -131,12 +132,14 @@
 serio_raw               4785  0
 shpchp                 24402  0
 slhc                    5555  1 ppp_generic
-snd                    59380  9 snd_pcm_oss,snd_soc_core,snd_hwdep,snd_timer,snd_pcm,snd_hda_codec,snd_hda_intel,snd_compress,snd_mixer_oss
+snd                    59380  17 snd_hda_codec_realtek,snd_pcm_oss,snd_soc_core,snd_hwdep,snd_timer,snd_pcm,snd_hda_codec_generic,snd_hda_codec,snd_hda_intel,snd_compress,snd_mixer_oss
 snd_compress            7211  1 snd_soc_core
-snd_hda_codec          85254  1 snd_hda_intel
-snd_hda_core           39531  4 snd_hda_ext_core,snd_hda_codec,snd_hda_intel,snd_soc_skl
+snd_hda_codec          85254  3 snd_hda_codec_realtek,snd_hda_codec_generic,snd_hda_intel
+snd_hda_codec_generic    55618  1 snd_hda_codec_realtek
+snd_hda_codec_realtek    58813  1
+snd_hda_core           39531  6 snd_hda_codec_realtek,snd_hda_ext_core,snd_hda_codec_generic,snd_hda_codec,snd_hda_intel,snd_soc_skl
 snd_hda_ext_core        9547  1 snd_soc_skl
-snd_hda_intel          24101  0
+snd_hda_intel          24101  3
 snd_hwdep               6186  1 snd_hda_codec
 snd_mixer_oss          14190  1 snd_pcm_oss
 snd_pcm                80588  8 snd_pcm_oss,snd_hda_ext_core,snd_soc_core,snd_hda_codec,snd_hda_intel,snd_soc_skl,snd_pcm_dmaengine,snd_hda_core
@@ -162,9 +165,6 @@
 usbhid                 36972  0
 uvcvideo               74695  0
 v4l2_common             3790  1 videobuf2_v4l2
-vboxdrv               372610  2 vboxnetadp,vboxnetflt
-vboxnetadp             19156  0
-vboxnetflt             18878  0
 vfat                   10415  1
 video                  25160  3 i915,dell_wmi,dell_laptop
 videobuf2_core         20349  2 uvcvideo,videobuf2_v4l2
@@ -173,7 +173,7 @@
 videobuf2_vmalloc       5030  1 uvcvideo
 videodev              133453  4 uvcvideo,v4l2_common,videobuf2_core,videobuf2_v4l2
 virt_dma                2020  1 idma64
-wmi                     7778  1 dell_wmi
+wmi                     7778  2 dell_led,dell_wmi
 x86_pkg_temp_thermal     5253  0
 xhci_hcd              112156  1 xhci_pci
 xhci_pci                4522  0
```

Loading snd_hda_codec_realtek and restarting my session restores the audio
