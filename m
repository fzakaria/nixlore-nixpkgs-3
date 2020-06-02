From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BPF Compiler Collection package broken
Date: Tue, 02 Jun 2020 16:17:51 +0000
Message-ID: <63924.c637659434@nixpkgs.nixlore.dev>
In-Reply-To: <63924@nixpkgs.nixlore.dev>
References: <63924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63924#issuecomment-637659434
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems fixed:
```
$ nix run nixpkgs.linuxPackages.bcc
$ biolatency 
could not open bpf map: start, error: Operation not permitted
Traceback (most recent call last):
  File "/nix/store/kapsi074mf66vg8231z0258aa9is0k4j-bcc-0.12.0/share/bcc/tools/.biolatency-wrapped", line 135, in <module>
    b = BPF(text=bpf_text)
  File "/nix/store/kapsi074mf66vg8231z0258aa9is0k4j-bcc-0.12.0/lib/python3.7/site-packages/bcc/__init__.py", line 347, in __init__
    raise Exception("Failed to compile BPF module %s" % (src_file or "<text>"))
Exception: Failed to compile BPF module <text>
$ sudo biolatency
[sudo] password for arian: 
Tracing block device I/O... Hit Ctrl-C to end.
^C
     usecs               : count     distribution
         0 -> 1          : 0        |                                        |
         2 -> 3          : 0        |                                        |
         4 -> 7          : 0        |                                        |
         8 -> 15         : 0        |                                        |
        16 -> 31         : 7        |****************************            |
        32 -> 63         : 4        |****************                        |
        64 -> 127        : 2        |********                                |
       128 -> 255        : 0        |                                        |
       256 -> 511        : 0        |                                        |
       512 -> 1023       : 10       |****************************************|
      1024 -> 2047       : 0        |                                        |
      2048 -> 4095       : 1        |****                                    |
      4096 -> 8191       : 0        |                                        |
      8192 -> 16383      : 1        |****                                    |

```
