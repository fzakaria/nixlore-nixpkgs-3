From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BOINC: WUProp tasks fail
Date: Mon, 05 Jun 2017 05:33:58 +0000
Message-ID: <26389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26389
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Stderr output
```
<core_client_version>7.4.42</core_client_version>
<![CDATA[
<message>
process exited with code 2 (0x2, -254)
</message>
<stderr_txt>
Process creation (../../projects/wuprop.boinc-af.org/data_collect_v4_419_x86_64-pc-linux-gnu__nci) failed: Error -1, errno=2
execv: No such file or directory

</stderr_txt>
]]>
```
Source: https://wuprop.boinc-af.org/result.php?resultid=71600227

### Steps to reproduce

1. install BOINC service
```
  services.boinc.enable = true;
  services.boinc.allowRemoteGuiRpc = true;
```
2. add [WUProp](https://wuprop.boinc-af.org/) project
3. let one task complete and see result

## Technical details

On my branch https://github.com/NixOS/nixpkgs/pull/25603 but shouldn't matter.

* System: NixOS 17.09.git.4979803 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.9
* Nixpkgs version: "17.03.1123.4a7a03913d"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26389
