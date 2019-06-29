From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BPF Compiler Collection package broken
Date: Sat, 29 Jun 2019 15:49:12 +0000
Message-ID: <63924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63924
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
None of the tools from `linuxPackages.bcc` seem to actually work

### Steps to reproduce
```
[arian@t490s:~]$ nix run nixpkgs.linuxPackages.bcc

[arian@t490s:~]$ biolatency 
chdir(/nix/store/5ldvscyj0ms5a730s88r52qx0h1wsgvm-linux-4.19.50-dev/lib/modules/4.19.55/build): No such file or directory
Traceback (most recent call last):
  File "/nix/store/dld56xqsg19njqs8sb4zliz59xy2v0lb-bcc-0.8.0/share/bcc/tools/.biolatency-wrapped", line 116, in <module>
    b = BPF(text=bpf_text)
  File "/nix/store/dld56xqsg19njqs8sb4zliz59xy2v0lb-bcc-0.8.0/lib/python3.7/site-packages/bcc/__init__.py", line 320, in __init__
    raise Exception("Failed to compile BPF text")
Exception: Failed to compile BPF text

[arian@t490s:~]$ tcpconnect 
chdir(/nix/store/5ldvscyj0ms5a730s88r52qx0h1wsgvm-linux-4.19.50-dev/lib/modules/4.19.55/build): No such file or directory
Traceback (most recent call last):
  File "/nix/store/dld56xqsg19njqs8sb4zliz59xy2v0lb-bcc-0.8.0/share/bcc/tools/.tcpconnect-wrapped", line 248, in <module>
    b = BPF(text=bpf_text)
  File "/nix/store/dld56xqsg19njqs8sb4zliz59xy2v0lb-bcc-0.8.0/lib/python3.7/site-packages/bcc/__init__.py", line 320, in __init__
    raise Exception("Failed to compile BPF text")
Exception: Failed to compile BPF text


```
## Technical details
Nixos 19.03

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63924
