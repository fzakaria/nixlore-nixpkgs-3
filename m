From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iwlwifi regression: wifi dies after some uptime
Date: Mon, 06 Feb 2017 19:45:32 +0000
Message-ID: <22365.c277791093@nixpkgs.nixlore.dev>
In-Reply-To: <22365@nixpkgs.nixlore.dev>
References: <22365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22365#issuecomment-277791093
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a data point, similar Intel hardware has been flakey in Arch Linux for me:
````
03:00.0 Network controller: Intel Corporation Wireless 7265 (rev 59)
````

E.g.  I got this spew today:
````
Feb 06 14:43:27 duuni wpa_supplicant[326]: wlp3s0: SME: Trying to authenticate with 24:a4:3c:50:c9:00 (SSID='tuxera-internal' freq=2437 MHz)
Feb 06 14:43:27 duuni kernel: wlp3s0: disconnect from AP 24:a4:3c:c1:b3:50 for new auth to 24:a4:3c:50:c9:00
Feb 06 14:43:27 duuni kernel: wlp3s0: authenticate with 24:a4:3c:50:c9:00
Feb 06 14:43:27 duuni kernel: wlp3s0: send auth to 24:a4:3c:50:c9:00 (try 1/3)
Feb 06 14:43:27 duuni wpa_supplicant[326]: wlp3s0: Trying to associate with 24:a4:3c:50:c9:00 (SSID='tuxera-internal' freq=2437 MHz)
Feb 06 14:43:27 duuni kernel: wlp3s0: authenticated
Feb 06 14:43:27 duuni kernel: wlp3s0: associate with 24:a4:3c:50:c9:00 (try 1/3)
Feb 06 14:43:27 duuni NetworkManager[250]: <info>  [1486385007.6451] device (wlp3s0): supplicant interface state: completed -> authenticating
Feb 06 14:43:27 duuni kernel: wlp3s0: RX AssocResp from 24:a4:3c:50:c9:00 (capab=0x431 status=0 aid=2)
Feb 06 14:43:27 duuni wpa_supplicant[326]: wlp3s0: Associated with 24:a4:3c:50:c9:00
Feb 06 14:43:27 duuni wpa_supplicant[326]: wlp3s0: CTRL-EVENT-SUBNET-STATUS-UPDATE status=0
Feb 06 14:43:27 duuni kernel: wlp3s0: associated
Feb 06 14:43:27 duuni NetworkManager[250]: <info>  [1486385007.6617] device (wlp3s0): supplicant interface state: authenticating -> associating
Feb 06 14:43:27 duuni NetworkManager[250]: <info>  [1486385007.6699] device (wlp3s0): supplicant interface state: associating -> associated
Feb 06 14:43:27 duuni NetworkManager[250]: <info>  [1486385007.7393] device (wlp3s0): supplicant interface state: associated -> 4-way handshake
Feb 06 14:43:27 duuni wpa_supplicant[326]: wlp3s0: WPA: Key negotiation completed with 24:a4:3c:50:c9:00 [PTK=CCMP GTK=CCMP]
Feb 06 14:43:27 duuni wpa_supplicant[326]: wlp3s0: CTRL-EVENT-CONNECTED - Connection to 24:a4:3c:50:c9:00 completed [id=0 id_str=]
Feb 06 14:43:27 duuni NetworkManager[250]: <info>  [1486385007.7618] device (wlp3s0): supplicant interface state: 4-way handshake -> completed
Feb 06 14:48:33 duuni kernel: iwlwifi 0000:03:00.0: Queue 2 stuck for 10000 ms.
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: Current SW read_ptr 214 write_ptr 2
Feb 06 14:48:34 duuni kernel: iwl data: 00000000: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: FH TRBs(0) = 0x80003045
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: FH TRBs(1) = 0x801020df
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: FH TRBs(2) = 0x00000000
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: FH TRBs(3) = 0x8030000b
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: FH TRBs(4) = 0x00000000
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: FH TRBs(5) = 0x00000000
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: FH TRBs(6) = 0x00000000
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: FH TRBs(7) = 0x00709046
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: Q 0 is active and mapped to fifo 3 ra_tid 0x0000 [12,12]
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: Q 1 is active and mapped to fifo 2 ra_tid 0x0000 [0,0]
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: Q 2 is active and mapped to fifo 1 ra_tid 0x0000 [214,2]
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: Q 3 is active and mapped to fifo 0 ra_tid 0x0000 [70,70]
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: Q 4 is inactive and mapped to fifo 0 ra_tid 0x0000 [0,0]
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: Q 5 is inactive and mapped to fifo 0 ra_tid 0x0000 [0,0]
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: Q 6 is inactive and mapped to fifo 0 ra_tid 0x0000 [0,0]
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: Q 7 is inactive and mapped to fifo 0 ra_tid 0x0000 [0,0]
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: Q 8 is active and mapped to fifo 3 ra_tid 0x0000 [0,0]
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: Q 9 is active and mapped to fifo 7 ra_tid 0x0000 [71,71]
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: Q 10 is inactive and mapped to fifo 0 ra_tid 0x0000 [0,0]
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: Q 11 is inactive and mapped to fifo 0 ra_tid 0x0000 [0,0]
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: Q 12 is inactive and mapped to fifo 0 ra_tid 0x0000 [0,0]
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: Q 13 is inactive and mapped to fifo 0 ra_tid 0x0000 [0,0]
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: Q 14 is inactive and mapped to fifo 0 ra_tid 0x0000 [0,0]
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: Q 15 is active and mapped to fifo 5 ra_tid 0x0000 [0,0]
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: Q 16 is active and mapped to fifo 1 ra_tid 0x07e0 [5,11]
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: Q 17 is inactive and mapped to fifo 0 ra_tid 0x0000 [6,6]
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: Q 18 is inactive and mapped to fifo 0 ra_tid 0x0000 [0,0]
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: Q 19 is inactive and mapped to fifo 0 ra_tid 0x0000 [0,0]
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: Q 20 is inactive and mapped to fifo 0 ra_tid 0x0000 [0,0]
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: Q 21 is inactive and mapped to fifo 0 ra_tid 0x0000 [0,0]
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: Q 22 is inactive and mapped to fifo 0 ra_tid 0x0000 [0,0]
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: Q 23 is inactive and mapped to fifo 0 ra_tid 0x0000 [0,0]
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: Q 24 is inactive and mapped to fifo 0 ra_tid 0x0000 [0,0]
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: Q 25 is inactive and mapped to fifo 0 ra_tid 0x0000 [0,0]
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: Q 26 is inactive and mapped to fifo 0 ra_tid 0x0000 [0,0]
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: Q 27 is inactive and mapped to fifo 0 ra_tid 0x0000 [0,0]
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: Q 28 is inactive and mapped to fifo 0 ra_tid 0x0000 [0,0]
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: Q 29 is inactive and mapped to fifo 0 ra_tid 0x0000 [0,0]
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: Q 30 is inactive and mapped to fifo 0 ra_tid 0x0000 [0,0]
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: Microcode SW error detected.  Restarting 0x2000000.
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: CSR values:
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: (2nd byte of CSR_INT_COALESCING is CSR_INT_PERIODIC_REG)
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0:        CSR_HW_IF_CONFIG_REG: 0X00489200
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0:          CSR_INT_COALESCING: 0X00000040
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0:                     CSR_INT: 0X00000000
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0:                CSR_INT_MASK: 0X00000000
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0:           CSR_FH_INT_STATUS: 0X00000000
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0:                 CSR_GPIO_IN: 0X00000000
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0:                   CSR_RESET: 0X00000000
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0:                CSR_GP_CNTRL: 0X080403c5
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0:                  CSR_HW_REV: 0X00000210
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0:              CSR_EEPROM_REG: 0Xd55555d5
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0:               CSR_EEPROM_GP: 0X00000000
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0:              CSR_OTP_GP_REG: 0Xd55555d5
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0:                 CSR_GIO_REG: 0X001f0042
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0:            CSR_GP_UCODE_REG: 0X00000000
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0:           CSR_GP_DRIVER_REG: 0X00000000
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0:           CSR_UCODE_DRV_GP1: 0X00000000
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0:           CSR_UCODE_DRV_GP2: 0X00000000
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0:                 CSR_LED_REG: 0X00000060
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0:        CSR_DRAM_INT_TBL_REG: 0X8821ee69
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0:        CSR_GIO_CHICKEN_BITS: 0X27800200
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0:             CSR_ANA_PLL_CFG: 0Xd55555d5
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0:      CSR_MONITOR_STATUS_REG: 0Xebb7f777
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0:           CSR_HW_REV_WA_REG: 0X0001001a
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0:        CSR_DBG_HPET_MEM_REG: 0Xffff0010
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: FH register values:
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0:         FH_RSCSR_CHNL0_STTS_WPTR_REG: 0X2209b800
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0:        FH_RSCSR_CHNL0_RBDCB_BASE_REG: 0X021deec0
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0:                  FH_RSCSR_CHNL0_WPTR: 0X000000f0
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0:         FH_MEM_RCSR_CHNL0_CONFIG_REG: 0X00801114
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0:          FH_MEM_RSSR_SHARED_CTRL_REG: 0X000000fc
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0:            FH_MEM_RSSR_RX_STATUS_REG: 0X03030000
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0:    FH_MEM_RSSR_RX_ENABLE_ERR_IRQ2DRV: 0X00000000
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0:                FH_TSSR_TX_STATUS_REG: 0X07ff0001
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0:                 FH_TSSR_TX_ERROR_REG: 0X00000000
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: Start IWL Error Log Dump:
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: Status: 0x00000000, count: 6
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: Loaded firmware version: 22.361476.0
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: 0x00000084 | NMI_INTERRUPT_UNKNOWN       
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: 0x00A002F0 | trm_hw_status0
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: 0x00000000 | trm_hw_status1
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: 0x00043850 | branchlink2
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: 0x0004A5E8 | interruptlink1
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: 0x0004A5E8 | interruptlink2
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: 0x00000000 | data1
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: 0x00000080 | data2
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: 0x07030000 | data3
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: 0xEBC16513 | beacon time
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: 0x656ABAF0 | tsf low
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: 0x00000063 | tsf hi
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: 0x00000000 | time gp1
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: 0xB71D1FE8 | time gp2
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: 0x00000000 | uCode revision type
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: 0x00000016 | uCode version major
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: 0x00058404 | uCode version minor
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: 0x00000210 | hw version
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: 0x00489200 | board version
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: 0x1005001C | hcmd
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: 0x00022002 | isr0
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: 0x00800000 | isr1
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: 0x00000002 | isr2
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: 0x004174C0 | isr3
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: 0x00000000 | isr4
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: 0x00000110 | last cmd Id
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: 0x00000000 | wait_event
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: 0x00004208 | l2p_control
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: 0x00000020 | l2p_duration
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: 0x0000033F | l2p_mhvalid
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: 0x000000A0 | l2p_addr_match
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: 0x00000015 | lmpm_pmg_sel
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: 0x03071928 | timestamp
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: 0x0034F000 | flow_handler
Feb 06 14:48:34 duuni kernel: ieee80211 phy0: Hardware restart was requested
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: L1 Enabled - LTR Enabled
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: L1 Enabled - LTR Enabled
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: L1 Enabled - LTR Enabled
Feb 06 14:48:34 duuni kernel: iwlwifi 0000:03:00.0: L1 Enabled - LTR Enabled
Feb 06 14:48:48 duuni kernel: wlp3s0: deauthenticated from 24:a4:3c:50:c9:00 (Reason: 7=CLASS3_FRAME_FROM_NONASSOC_STA)
Feb 06 14:48:49 duuni wpa_supplicant[326]: wlp3s0: CTRL-EVENT-DISCONNECTED bssid=24:a4:3c:50:c9:00 reason=7
Feb 06 14:48:49 duuni NetworkManager[250]: <warn>  [1486385329.0617] sup-iface[0x2846c50,wlp3s0]: connection disconnected (reason 7)
Feb 06 14:48:49 duuni wpa_supplicant[326]: wlp3s0: SME: Trying to authenticate with 24:a4:3c:50:c9:00 (SSID='tuxera-internal' freq=2437 MHz)
Feb 06 14:48:49 duuni kernel: wlp3s0: authenticate with 24:a4:3c:50:c9:00
Feb 06 14:48:49 duuni NetworkManager[250]: <info>  [1486385329.1040] device (wlp3s0): supplicant interface state: completed -> authenticating
Feb 06 14:48:49 duuni kernel: wlp3s0: send auth to 24:a4:3c:50:c9:00 (try 1/3)
Feb 06 14:48:49 duuni kernel: wlp3s0: send auth to 24:a4:3c:50:c9:00 (try 2/3)
Feb 06 14:48:49 duuni kernel: wlp3s0: send auth to 24:a4:3c:50:c9:00 (try 3/3)
````

Kernel is 4.9.6.
