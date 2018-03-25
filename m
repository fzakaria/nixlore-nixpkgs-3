From: "FlorentBecker" <FlorentBecker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: brcmfmac broken with kernel 4.14 (nixos)
Date: Sun, 25 Mar 2018 10:49:56 +0000
Message-ID: <37758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37758
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I boot my thinkpad t460s, the wifi card does not appear (device wlp4s0) is nowhere to be seen. At boot, brcmfmac fails loading with a timeout:

```
mars 25 12:41:43 xxxxx kernel: brcmfmac: brcmf_msgbuf_query_dcmd: Timeout on response for qu>
mars 25 12:41:43 xxxxx kernel: brcmfmac: brcmf_c_preinit_dcmds: Retreiving cur_etheraddr fai>
mars 25 12:41:43 xxxxx kernel: brcmfmac: brcmf_bus_started: failed: -5
mars 25 12:41:43 xxxxx kernel: brcmfmac: brcmf_pcie_attach_bus: dongle is not responding
```

## Technical details

Here is the relevant line from lspci:
04:00.0 Network controller: Broadcom Limited BCM4356 802.11ac Wireless Network Adapter (rev 02)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37758
