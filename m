From: "nhooyr" <nhooyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openssh ssh_exchange_identification
Date: Sun, 16 Oct 2016 04:36:57 +0000
Message-ID: <19589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19589
X-GitHub-Login: nhooyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If you have no hostkeys and try to connect to the openssh server, it will generate the keys but also send quite a bit of information to the client. I am not sure if this is an actual security issue but I wanted to bring it up just to make sure.
### Steps to reproduce
1. Delete hostkeys in /etc/ssh.
2. Connect with `ssh server -vvv`
3. The output will include
```
debug1: ssh_exchange_identification: Generating public/private rsa key pair.

debug1: ssh_exchange_identification: Your identification has been saved in /etc/ssh/ssh_host_rsa_key.

debug1: ssh_exchange_identification: Your public key has been saved in /etc/ssh/ssh_host_rsa_key.pub.

debug1: ssh_exchange_identification: The key fingerprint is:

debug1: ssh_exchange_identification: SHA256:Af1joLm9G8HaM4G6DXKUuUmg72kv2lq7PSadDvkSmHs root@aubble.com

debug1: ssh_exchange_identification: The key's randomart image is:

debug1: ssh_exchange_identification: +---[RSA 4096]----+

debug1: ssh_exchange_identification: |      ..         |

debug1: ssh_exchange_identification: |       .o        |

debug1: ssh_exchange_identification: |  .    o.o       |

debug1: ssh_exchange_identification: | . . ooo .+      |

debug1: ssh_exchange_identification: |.o  = .oS. .     |

debug1: ssh_exchange_identification: |o..+ +.o.o       |

debug1: ssh_exchange_identification: | .*o*.. =.       |

debug1: ssh_exchange_identification: |.+EO=+  .+       |

debug1: ssh_exchange_identification: |o=*O*.. ..       |

debug1: ssh_exchange_identification: +----[SHA256]-----+

debug1: ssh_exchange_identification: Generating public/private ed25519 key pair.

debug1: ssh_exchange_identification: Your identification has been saved in /etc/ssh/ssh_host_ed25519_key.

debug1: ssh_exchange_identification: Your public key has been saved in /etc/ssh/ssh_host_ed25519_key.pub.

debug1: ssh_exchange_identification: The key fingerprint is:

debug1: ssh_exchange_identification: SHA256:nF4r3qmT2vqO8uSCvLCZP1rKK6k3ajwti6Dp/i9yqlU root@aubble.com

debug1: ssh_exchange_identification: The key's randomart image is:

debug1: ssh_exchange_identification: +--[ED25519 256]--+

debug1: ssh_exchange_identification: |                 |

debug1: ssh_exchange_identification: |                 |

debug1: ssh_exchange_identification: |                 |

debug1: ssh_exchange_identification: |       . .       |

debug1: ssh_exchange_identification: |    E   S .      |

debug1: ssh_exchange_identification: |   .   . . .     |

debug1: ssh_exchange_identification: |+o+.  . o..      |

debug1: ssh_exchange_identification: |B/*+oo +oo .     |

debug1: ssh_exchange_identification: |^%%=o=*=*oo      |

debug1: ssh_exchange_identification: +----[SHA256]-----+
```
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...) 17.03.git.69e01ff (Gorilla)
- Nix version: (run `nix-env --version`) nix-env (Nix) 1.11.4
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`) "17.03.git.69e01ffM"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19589
