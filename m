From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Docker container can't connect to internet
Date: Fri, 25 Mar 2016 14:42:16 +0000
Message-ID: <14200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14200
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: `Linux alpha 4.4.4 #1-NixOS SMP Thu Mar 3 23:10:04 UTC 2016 x86_64 GNU/Linux`
- System: `16.09pre78286.0bf8a1a (Emu)`
- Nix version: `nix-env (Nix) 1.11.2`
- Nixpkgs version: `16.09pre78286.0bf8a1a`
## Describe your issue here

Docker containers can't connect to internet.

```
$ ping google.com -c1
PING google.com (216.58.220.206) 56(84) bytes of data.
64 bytes from nrt13s36-in-f14.1e100.net (216.58.220.206): icmp_seq=1 ttl=49 time=55.2 ms

$ docker run -ti ubuntu ping google.com -c1
ping: unknown host google.com
```

It seems it has something to do with the DNS used by docker. (`8.8.8.8` and `8.8.4.4`)
## Step to reproduce
1. enable docker in `configuration.nix`
   
   ```
   virtualisation.docker.enable = true;
   ```
2. run `ping` from a container
   
   ```
   $ docker run -ti ubuntu ping google.com -c1
   ```

cc docker maintainers @offlinehacker @tailhook

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14200
