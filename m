From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "virtualbox: Enable hardening by default" breaks VirtualBox
Date: Wed, 10 Dec 2014 16:40:42 +0000
Message-ID: <5283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5283
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 3e49487c1a3289acdb72c15e7a6d6105070dd420 breaks VirtualBox (at least for users, I haven't tried it as root) by creating files in `/root/VirtualBox VMs`:

```
user$ nixos-version 
15.05pre54360.5c52382 (Caterpillar)
user$ VBoxManage createvm --name foo --register
Virtual machine 'foo' is created and registered.
UUID: be27b224-d905-4712-84e7-1aed13496d7e
Settings file: '/root/VirtualBox VMs/foo/foo.vbox'
user$ VBoxManage startvm be27b224-d905-4712-84e7-1aed13496d7e
Waiting for VM "be27b224-d905-4712-84e7-1aed13496d7e" to power on...
VBoxManage: error: The virtual machine 'foo' has terminated unexpectedly during startup with exit code 1 (0x1)
VBoxManage: error: Details: code NS_ERROR_FAILURE (0x80004005), component Machine, interface IMachine
```

Reverting 3e49487c1a3289acdb72c15e7a6d6105070dd420 (as I did in 9dcdeed6799825c35b31ff80ffbde4b8a28915c0) yields the expected behavior:

```
user$ nixos-version 
15.05.git.9dcdeed (Caterpillar)
user$ VBoxManage createvm --name foo --register
Virtual machine 'foo' is created and registered.
UUID: 6c283577-029d-4ede-bf53-0ea00f2266f2
Settings file: '/home/user/VirtualBox VMs/foo/foo.vbox
user$ VBoxManage startvm 6c283577-029d-4ede-bf53-0ea00f2266f2
Waiting for VM "6c283577-029d-4ede-bf53-0ea00f2266f2" to power on...
VM "6c283577-029d-4ede-bf53-0ea00f2266f2" has been successfully started.
```

In both cases I use following configuration:

```
user$ grep -i virtualbox /etc/nixos/configuration.nix 
  #services.virtualbox.enable = true;
  services.virtualboxGuest.enable = false;
  services.virtualboxHost.enable = true;
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5283
