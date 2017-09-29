From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: security.lockKernelModules hides(?) /boot device
Date: Fri, 29 Sep 2017 17:46:34 +0000
Message-ID: <29019.c333193008@nixpkgs.nixlore.dev>
In-Reply-To: <29019@nixpkgs.nixlore.dev>
References: <29019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29019#issuecomment-333193008
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did nothing but log in and open a terminal, let me pull my module list...

Edit: here we go

Looks like the above modules are not loaded

Click to expand
<pre>
Module                  Size  Used by
ipt_MASQUERADE         16384  2
nf_nat_masquerade_ipv4    16384  1 ipt_MASQUERADE
nf_conntrack_netlink    32768  0
xfrm_user              32768  1
xfrm_algo              16384  1 xfrm_user
xt_addrtype            16384  2
br_netfilter           24576  0
bridge                135168  1 br_netfilter
stp                    16384  1 bridge
llc                    16384  2 bridge,stp
ctr                    16384  4
ccm                    20480  6
af_packet              40960  16
nfnetlink_queue        24576  1
nfnetlink              16384  5 nfnetlink_queue,nf_conntrack_netlink
iptable_mangle         16384  1
xt_NFQUEUE             16384  2
xt_mark                16384  2
hid_generic            16384  0
usbhid                 45056  0
hid                   110592  2 hid_generic,usbhid
joydev                 20480  0
mousedev               20480  0
snd_hda_codec_hdmi     49152  1
snd_hda_codec_realtek    77824  1
snd_hda_codec_generic    69632  1 snd_hda_codec_realtek
snd_soc_skl            73728  0
snd_soc_skl_ipc        49152  1 snd_soc_skl
snd_soc_sst_ipc        16384  1 snd_soc_skl_ipc
snd_soc_sst_dsp        24576  1 snd_soc_skl_ipc
snd_hda_ext_core       20480  1 snd_soc_skl
snd_soc_sst_match      16384  1 snd_soc_skl
arc4                   16384  2
snd_soc_core          192512  1 snd_soc_skl
x86_pkg_temp_thermal    16384  0
intel_powerclamp       16384  0
snd_compress           20480  1 snd_soc_core
ac97_bus               16384  1 snd_soc_core
coretemp               16384  0
snd_pcm_dmaengine      16384  1 snd_soc_core
crct10dif_pclmul       16384  0
crc32_pclmul           16384  0
ghash_clmulni_intel    16384  0
intel_cstate           16384  0
rtsx_pci_ms            20480  0
rtsx_pci_sdmmc         24576  0
mmc_core              126976  1 rtsx_pci_sdmmc
iwlmvm                294912  0
memstick               16384  1 rtsx_pci_ms
iptable_nat            16384  1
mei_wdt                16384  0
nf_nat_ipv4            16384  1 iptable_nat
nf_nat                 24576  2 nf_nat_masquerade_ipv4,nf_nat_ipv4
i915                 1478656  6
mac80211              557056  1 iwlmvm
wmi_bmof               16384  0
nf_conntrack_ipv6      20480  1
nf_defrag_ipv6         36864  1 nf_conntrack_ipv6
nf_conntrack_ipv4      16384  6
nf_defrag_ipv4         16384  1 nf_conntrack_ipv4
xt_conntrack           16384  4
nf_conntrack          106496  8 nf_conntrack_ipv6,nf_conntrack_ipv4,ipt_MASQUERADE,nf_conntrack_netlink,nf_nat_masquerade_ipv4,xt_conntrack,nf_nat_ipv4,nf_nat
libcrc32c              16384  2 nf_conntrack,nf_nat
evdev                  20480  16
drm_kms_helper        135168  1 i915
iwlwifi               221184  1 iwlmvm
efi_pstore             16384  0
input_leds             16384  0
ip6t_rpfilter          16384  1
pstore                 20480  1 efi_pstore
ipt_rpfilter           16384  1
mac_hid                16384  0
snd_hda_intel          36864  3
ip6table_raw           16384  1
intel_uncore          106496  0
iptable_raw            16384  1
cfg80211              524288  3 iwlmvm,iwlwifi,mac80211
e1000e                225280  0
drm                   299008  5 i915,drm_kms_helper
snd_hda_codec         106496  4 snd_hda_intel,snd_hda_codec_hdmi,snd_hda_codec_generic,snd_hda_codec_realtek
xt_pkttype             16384  2
nf_log_ipv6            16384  1
serio_raw              16384  0
intel_rapl_perf        16384  0
nf_log_ipv4            16384  1
nf_log_common          16384  2 nf_log_ipv6,nf_log_ipv4
xt_LOG                 16384  2
psmouse               118784  0
xt_tcpudp              16384  4
efivars                20480  1 efi_pstore
snd_hda_core           65536  7 snd_hda_intel,snd_hda_codec,snd_hda_ext_core,snd_soc_skl,snd_hda_codec_hdmi,snd_hda_codec_generic,snd_hda_codec_realtek
snd_hwdep              16384  1 snd_hda_codec
snd_pcm                81920  8 snd_hda_intel,snd_hda_codec,snd_pcm_dmaengine,snd_hda_ext_core,snd_hda_core,snd_soc_skl,snd_hda_codec_hdmi,snd_soc_core
ptp                    20480  1 e1000e
pps_core               20480  1 ptp
snd_timer              28672  1 snd_pcm
rtsx_pci               49152  2 rtsx_pci_sdmmc,rtsx_pci_ms
thinkpad_acpi          77824  1
nvram                  16384  1 thinkpad_acpi
wmi                    20480  1 wmi_bmof
rfkill                 24576  4 thinkpad_acpi,cfg80211
intel_gtt              20480  1 i915
snd                    61440  17 snd_compress,snd_hda_intel,snd_hwdep,snd_hda_codec,snd_timer,thinkpad_acpi,snd_hda_codec_hdmi,snd_hda_codec_generic,snd_hda_codec_realtek,snd_soc_core,snd_pcm
soundcore              16384  1 snd
led_class              16384  3 iwlmvm,input_leds,thinkpad_acpi
agpgart                32768  2 intel_gtt,drm
i2c_algo_bit           16384  1 i915
ip6table_filter        16384  1
battery                20480  0
fb_sys_fops            16384  1 drm_kms_helper
ip6_tables             24576  2 ip6table_filter,ip6table_raw
ac                     16384  0
syscopyarea            16384  1 drm_kms_helper
iptable_filter         16384  1
sysfillrect            16384  1 drm_kms_helper
mei_me                 36864  1
sysimgblt              16384  1 drm_kms_helper
video                  36864  2 thinkpad_acpi,i915
intel_pch_thermal      16384  0
mei                    86016  3 mei_me,mei_wdt
button                 16384  1 i915
i2c_core               61440  5 i2c_algo_bit,psmouse,i915,drm_kms_helper,drm
thermal                20480  0
shpchp                 32768  0
msr                    16384  0
loop                   28672  0
kvm_intel             192512  0
kvm                   516096  1 kvm_intel
irqbypass              16384  1 kvm
efivarfs               16384  1
ip_tables              24576  4 iptable_mangle,iptable_filter,iptable_raw,iptable_nat
x_tables               24576  17 ipt_rpfilter,xt_LOG,xt_pkttype,iptable_mangle,ip_tables,ip6t_rpfilter,iptable_filter,xt_mark,xt_tcpudp,iptable_raw,ipt_MASQUERADE,xt_NFQUEUE,ip6table_filter,xt_addrtype,ip6table_raw,xt_conntrack,ip6_tables
ipv6                  413696  50 ip6t_rpfilter,nf_conntrack_ipv6,nf_defrag_ipv6,bridge
crc_ccitt              16384  1 ipv6
autofs4                36864  3
atkbd                  28672  0
libps2                 16384  2 atkbd,psmouse
xhci_pci               16384  0
xhci_hcd              188416  1 xhci_pci
usbcore               212992  3 usbhid,xhci_pci,xhci_hcd
sd_mod                 45056  3
usb_common             16384  1 usbcore
i8042                  24576  0
rtc_cmos               20480  0
serio                  20480  7 serio_raw,atkbd,psmouse,i8042
dm_mod                106496  0
dax                    20480  1 dm_mod
crc32c_generic         16384  0
crc32c_intel           24576  2
btrfs                1060864  1
xor                    24576  1 btrfs
raid6_pq              114688  1 btrfs
veth                   16384  0
aesni_intel           184320  5
aes_x86_64             20480  1 aesni_intel
crypto_simd            16384  1 aesni_intel
cryptd                 20480  3 crypto_simd,ghash_clmulni_intel,aesni_intel
glue_helper            16384  1 aesni_intel
ahci                   36864  2
libahci                28672  1 ahci
libata                208896  2 ahci,libahci
scsi_mod              196608  2 sd_mod,libata
</pre>
