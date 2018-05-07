From: "sid-kap" <sid-kap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Curl progress output gets mangled while running nixos-rebuild
Date: Mon, 07 May 2018 15:45:16 +0000
Message-ID: <40130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40130
X-GitHub-Login: sid-kap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The output of `curl` when downloading nix packages during `nixos-rebuild` is really ugly:

```
5 33.0M   55 18.3M    0
   0   289k      0  0:01:56  0:01:05
  0:00:51
 276k
 23 51.1M   23 12.1M    0     0   288k      0  0:03:01  0:00:43  0:02:18  277k
 70 27.2M   70 19.1M
  0     0   293k      0  0:01:35  0:01:07  0:00:28  290k
 65 99.6M   65 65.5
 71 27.2M   71 19.3M    0     0   291k      0
M    0     0   302k      0  0:05:37  0:03:
 0:01:35  0:01:08
42  0:01:55
 0:00:27  28
 24 51.1M   24 12
 306k
6k
.4M    0     0
  288k
    0  0
:03:01  0:
00:44  0
:02:17
315k
 56 33.0M   56
18.7M    0     0   290k
      0
0:01:56
 0:01:0
6  0:00:
50  289k
 57 33.0M   57 19.0M
 24 51.1M   24 12.6M    0     0   288k      0  0:03:01  0:00:45  0:02:16  291k
0     0   290k      0  0:01:56  0:01:07  0:0
0:49  288
k
 72 27.2M   72 19.6M
 66 99.6M   66 65.8M    0     0   30
0     0   291k      0  0:01:35  0:01:09  0:00:26  2
2k      0  0:05:
86k
37  0:03:43  0:
01:54  2
89k
 66 99.6M   66 66.0M    0     0   302k      0  0:05:37  0:03:44  0:01:53  288k
 73 27.2M   73 19.9M    0     0   291k      0  0:01:35  0:01:10  0:00:25  287k
 58 33.0M   58 19.2M    0     0   290k      0  0:01:56  0:01:08  0:00:48  289k
 25 51.1M   25 12.9M   
```

I think it might be because of a concurrency issue with multiple threads trying to write to the console at the same time?

### Steps to reproduce

```
sudo nixos-rebuild switch --upgrade
```

## Technical details

 - system: `"x86_64-linux"`                                                                                                                                                                                          
 - host os: `Linux 4.9.73, NixOS, 18.03pre124015.f59a0f7f1a6 (Impala)`                                                                                                                                               
 - multi-user?: `yes`                                                                                                                                                                                                
 - sandbox: `no`                                                                                                                                                                                                     
 - version: `nix-env (Nix) 1.11.16`                                                                                                                                                                                  
 - channels(sidharth): `""`                                                                                                                                                                                          
 - channels(root): `"nixos-18.09pre139319.1d9330d63a5"`                                                                                                                                                              
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40130
