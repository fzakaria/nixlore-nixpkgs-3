From: "mattias01" <mattias01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: azure-cli version 0.10.5 not able to deploy NixOS on Azure.
Date: Thu, 06 Oct 2016 16:05:32 +0000
Message-ID: <19303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19303
X-GitHub-Login: mattias01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

azure-cli version 0.10.5 is not able to deploy NixOS on Azure. Tested with 16.3 and unstable .vhd images.
It tries to create and start the vm but fails due to a timeout (~20-30mins).
### Steps to reproduce

Follow the instructions on https://nixos.org/nixos/download.html to create an instance on azure.
Note: 
the syntax in the instructions needs to be adjusted slightly to work with azure-cli version 0.10.5.
"--type" -> "--sku-name"
*-address-prefix needs valid CIDR notation:
10.0.0.1/16 -> 10.0.0.0/16
10.0.1.1/24 -> 10.0.1.0/24
## Technical details
- System: Windows, Ubuntu on windows
## Workaround

Revert to version 0.9.17 of azure-cli. (other later versions might work as well, but have not been tested)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19303
