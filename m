From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iwlwifi regression: wifi dies after some uptime
Date: Thu, 02 Feb 2017 08:00:12 +0000
Message-ID: <22365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22365
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Wifi with a recent update on `release-16.09` has unstable wifi. Internal wifi module starts breaking off connectivity after a while. I've not yet determined which exact update is the cause. Going back a few generations of NixOS fixes the issue. The issues happens with linux 4.4.45 and not with 4.4.39.
```
Feb 01 11:34:27 joga kernel: iwlwifi 0000:04:00.0: loaded firmware version 17.352738.0 op_mode iwlmvm
Feb 01 11:34:27 joga kernel: iwlwifi 0000:04:00.0: Detected Intel(R) Dual Band Wireless AC 7260, REV=0x144
Feb 01 11:34:27 joga kernel: iwlwifi 0000:04:00.0: L1 Enabled - LTR Enabled
Feb 01 11:34:27 joga kernel: iwlwifi 0000:04:00.0: L1 Enabled - LTR Enabled
Feb 01 11:34:27 joga kernel: iwlwifi 0000:04:00.0 wlp4s0: renamed from wlan0
Feb 01 11:34:29 joga kernel: iwlwifi 0000:04:00.0: L1 Enabled - LTR Enabled
Feb 01 11:34:29 joga kernel: iwlwifi 0000:04:00.0: L1 Enabled - LTR Enabled
Feb 01 11:34:29 joga kernel: iwlwifi 0000:04:00.0: L1 Enabled - LTR Enabled
Feb 01 11:34:29 joga kernel: iwlwifi 0000:04:00.0: L1 Enabled - LTR Enabled
Feb 01 12:46:22 joga kernel: iwlwifi 0000:04:00.0: Queue 16 stuck for 10000 ms.
Feb 01 12:46:22 joga kernel: iwlwifi 0000:04:00.0: Current SW read_ptr 225 write_ptr 184
Feb 01 12:46:22 joga kernel: WARNING: CPU: 3 PID: 0 at /tmp/nix-build-linux-4.4.45.drv-0/linux-4.4.45/drivers/net/wireless/iwlwifi/pcie/trans.c:1552 iwl_trans_pcie_grab_nic_access+0xfb/0x110 [iwlwifi]()
Feb 01 12:46:22 joga kernel: Modules linked in: drbg ansi_cprng ctr ccm af_packet nf_conntrack_ipv6 nf_defrag_ipv6 nf_conntrack_ipv4 nf_defrag_ipv4 xt_conntrack ip6t_rpfilter ipt_rpfilter ip6table_raw bnep iptable_raw xt_pkttype nf_log_ipv6 nf_log_ipv4 nf_log_common xt_LOG xt_tcpudp ip6table_filter ip6_tables iptable_filter snd_hda_codec_hdmi hid_sensor_als hid_sensor_gyro_3d hid_sensor_magn_3d hid_sensor_rotation hid_sensor_accel_3d hid_sensor_incl_3d hid_sensor_trigger industrialio_triggered_buffer kfifo_buf industrialio joydev hid_sensor_custom hid_sensor_iio_common mousedev wacom cdc_ether usbnet r8152 hid_sensor_hub mii nls_iso8859_1 nls_cp437 iwlmvm hid_multitouch vfat fat mac80211 btusb btrtl btbcm btintel bluetooth iwlwifi x86_pkg_temp_thermal crc16 intel_powerclamp coretemp crct10dif_pclmul crc32_pclmul
Feb 01 12:46:22 joga kernel:  [<ffffffffc094c13f>] ? iwl_read32+0x1f/0x90 [iwlwifi]
Feb 01 12:46:22 joga kernel:  [<ffffffffc095a91b>] iwl_trans_pcie_grab_nic_access+0xfb/0x110 [iwlwifi]
Feb 01 12:46:22 joga kernel:  [<ffffffffc0958d0f>] iwl_trans_pcie_read_mem+0x2f/0xa0 [iwlwifi]
Feb 01 12:46:22 joga kernel:  [<ffffffffc0954d7c>] iwl_pcie_txq_stuck_timer+0xdc/0x390 [iwlwifi]
Feb 01 12:46:22 joga kernel:  [<ffffffffc0954ca0>] ? iwl_pcie_txq_unmap+0xf0/0xf0 [iwlwifi]
Feb 01 12:46:22 joga kernel:  [<ffffffffc0954ca0>] ? iwl_pcie_txq_unmap+0xf0/0xf0 [iwlwifi]
Feb 01 12:46:22 joga kernel: iwlwifi 0000:04:00.0: FH TRBs(0) = 0x5a5a5a5a
Feb 01 12:46:22 joga kernel: iwlwifi 0000:04:00.0: FH TRBs(1) = 0x5a5a5a5a
Feb 01 12:46:22 joga kernel: iwlwifi 0000:04:00.0: FH TRBs(2) = 0x5a5a5a5a
Feb 01 12:46:22 joga kernel: iwlwifi 0000:04:00.0: FH TRBs(3) = 0x5a5a5a5a
Feb 01 12:46:22 joga kernel: iwlwifi 0000:04:00.0: FH TRBs(4) = 0x5a5a5a5a
Feb 01 12:46:22 joga kernel: iwlwifi 0000:04:00.0: FH TRBs(5) = 0x5a5a5a5a
Feb 01 12:46:22 joga kernel: iwlwifi 0000:04:00.0: FH TRBs(6) = 0x5a5a5a5a
Feb 01 12:46:22 joga kernel: iwlwifi 0000:04:00.0: FH TRBs(7) = 0x5a5a5a5a
```
```
04:00.0 Network controller: Intel Corporation Wireless 7260 (rev 83)
        Subsystem: Intel Corporation Wireless-N 7260
        Flags: bus master, fast devsel, latency 0, IRQ 45
        Memory at f0500000 (64-bit, non-prefetchable) [size=8K]
        Capabilities: [c8] Power Management version 3
        Capabilities: [d0] MSI: Enable+ Count=1/1 Maskable- 64bit+
        Capabilities: [40] Express Endpoint, MSI 00
        Capabilities: [100] Advanced Error Reporting
        Capabilities: [140] Device Serial Number f8-16-54-ff-ff-68-08-71
        Capabilities: [14c] Latency Tolerance Reporting
        Capabilities: [154] Vendor Specific Information: ID=cafe Rev=1 Len=014 <?>
        Kernel driver in use: iwlwifi
        Kernel modules: iwlwifi
```
### Steps to reproduce

* boot on computer with `Intel Corporation Wireless 7260`
* connect to wifi
* access network until it breaks

## Technical details

* System:
    16.09.1421.cdfd269 (Flounder) (but this is on the working generation from 2017-01-02)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: "16.09.1601.dc96f03" (but this is on the working generation from 2017-01-02)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22365
