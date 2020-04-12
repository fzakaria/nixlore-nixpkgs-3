From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/rasdaemon: init with 0.6.7
Date: Sun, 12 Apr 2020 09:06:36 +0000
Message-ID: <85039.c612585528@nixpkgs.nixlore.dev>
In-Reply-To: <85039@nixpkgs.nixlore.dev>
References: <85039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85039#issuecomment-612585528
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> determine what config options are needed

`CONFIG_EDAC_DEBUG` is needed for testing.

> DIMM labels

The format is:
```
Vendor: <vendor-name>
  Product: <product-name>
  Model: <model-name>
    <label>:  <mc>.<top>.<mid>.<low>
```
Have never actually bothered decoding these, but a rough example would be:
```
Vendor: Dell Inc.
  Product: PowerEdge R740
  Model: 08D89F
    DIMM_A1:  0.0.0; DIMM_A2:  0.1.0;
```
Though those labels are nonsensical, but they do provide output:
```
ras-mc-ctl --print-labels
LOCATION                            CONFIGURED LABEL     SYSFS CONTENTS      
mc0 channel 0 slot 0                DIMM_A1              CPU_SrcID#0_MC#0_Chan#0_DIMM#0
mc0 channel 1 slot 0                DIMM_A2              CPU_SrcID#0_MC#0_Chan#1_DIMM#0
```
Both `Product` and `Model` can be a comma delimited list.

I hope this helps a bit.
