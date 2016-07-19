From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Systemd services with generated names fail silently
Date: Tue, 19 Jul 2016 11:29:51 +0000
Message-ID: <17102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17102
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When you create service with dynamically created name (created from string, like "service-name" or systemd.services."${name}") when job fails there is no error message and everything looks OK (it fails only sometimes but it should fail always when there is an error)
### Steps to reproduce

Create service like that:

```
systemd.services."crazy" = {                                            
 wantedBy = ["multi-user.target"];                                     
 after = ["network.target"];                                           
 script = "exit 1;";                                                   
};
```

nixos-rebuild test
## Technical details
- System: (NixOS: 16.09pre85931.125ffff (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre85931.125ffff

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17102
