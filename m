From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromium won't start under a grsecurity kernel
Date: Tue, 02 Aug 2016 23:18:18 +0000
Message-ID: <17460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17460
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Running chromium with a grsecurity kernel yields the error:
```
[1500:1500:0802/235641:FATAL:setuid_sandbox_host.cc(162)] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I'm aborting now. You need to make sure that /nix/store/6xhfxlrnjwq8f54qpmzp9c0jjpxya8b0-chromium-51.0.2704.103/libexec/chromium/chrome-sandbox is owned by root and has mode 4755.
#0 0x002b7fe2835e base::debug::StackTrace::StackTrace()
#1 0x002b7fe3ccde logging::LogMessage::~LogMessage()
#2 0x002b82971a1e sandbox::SetuidSandboxHost::PrependWrapper()
#3 0x002b8273d895 content::ZygoteCommunication::Init()
#4 0x002b8273debe content::CreateZygote()
#5 0x002b827beb54 content::BrowserMainLoop::EarlyInitialization()
#6 0x002b825e406b content::BrowserMainRunnerImpl::Initialize()
#7 0x002b825e3303 content::BrowserMain()
#8 0x002b7fdfbbad content::ContentMainRunnerImpl::Run()
#9 0x002b7fdfb081 content::ContentMain()
#10 0x002b7fa3a8da ChromeMain
#11 0x039130667770 __libc_start_main
#12 0x002b7fa3a789 _start
```
### Steps to reproduce
``` bash
$ cat > test.nix << EOF
{ config, pkgs, ... }:

{
  # The two misbehaving kids
  security.grsecurity.enable = true;
  environment.systemPackages = with pkgs; [ chromium ];

  # Some X environment
  services.xserver.enable = true;
  services.xserver.displayManager.lightdm.enable = true;
  services.xserver.windowManager.i3.enable = true;

  # A user
  users.extraUsers.testUser = {
    isNormalUser = true;
    uid = 1000;
    password = "";
  };
}
EOF
$ nixos-rebuild build-vm -I nixos-config=./test.nix && ./result/bin/run-nixos-vm 
```
Login as `testUser`, pop open a terminal (Mod4+Enter), invoke `chromium-browser`.
## Technical details
- System: NixOS
- Nixpkgs version: 26a2392

cc @aszlig @thoughtpolice @joachifm

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17460
