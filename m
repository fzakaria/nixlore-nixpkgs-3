From: "fubarbaz" <fubarbaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [bug] cdc_ether kevent 11 may have been dropped
Date: Wed, 30 Nov 2016 13:18:34 +0000
Message-ID: <20815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20815
X-GitHub-Login: fubarbaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dmesg is full of the below which makes tty1 practically impossible to use.

Relevant: https://bugzilla.redhat.com/show_bug.cgi?id=1383810

The laptop is connected via a Dell screen which has an USB hub in it over which I receive ethernet. 

```
[93099.076144] net_ratelimit: 69 callbacks suppressed
[93099.076147] cdc_ether 2-2.1:2.0 enp0s20f0u2u1c2: kevent 11 may have been dropped
[93099.139983] cdc_ether 2-2.1:2.0 enp0s20f0u2u1c2: kevent 11 may have been dropped
[93099.204157] cdc_ether 2-2.1:2.0 enp0s20f0u2u1c2: kevent 11 may have been dropped
[93099.268015] cdc_ether 2-2.1:2.0 enp0s20f0u2u1c2: kevent 11 may have been dropped
[93099.332164] cdc_ether 2-2.1:2.0 enp0s20f0u2u1c2: kevent 11 may have been dropped
[93099.396141] cdc_ether 2-2.1:2.0 enp0s20f0u2u1c2: kevent 11 may have been dropped
[93099.459989] cdc_ether 2-2.1:2.0 enp0s20f0u2u1c2: kevent 11 may have been dropped
[93099.523985] cdc_ether 2-2.1:2.0 enp0s20f0u2u1c2: kevent 11 may have been dropped
[93099.588169] cdc_ether 2-2.1:2.0 enp0s20f0u2u1c2: kevent 11 may have been dropped
[93099.652157] cdc_ether 2-2.1:2.0 enp0s20f0u2u1c2: kevent 11 may have been dropped
[93104.132169] net_ratelimit: 69 callbacks suppressed
[93104.132172] cdc_ether 2-2.1:2.0 enp0s20f0u2u1c2: kevent 11 may have been dropped
[93104.196162] cdc_ether 2-2.1:2.0 enp0s20f0u2u1c2: kevent 11 may have been dropped
[93104.260150] cdc_ether 2-2.1:2.0 enp0s20f0u2u1c2: kevent 11 may have been dropped
[93104.324136] cdc_ether 2-2.1:2.0 enp0s20f0u2u1c2: kevent 11 may have been dropped
[93104.388145] cdc_ether 2-2.1:2.0 enp0s20f0u2u1c2: kevent 11 may have been dropped
[93104.452053] cdc_ether 2-2.1:2.0 enp0s20f0u2u1c2: kevent 11 may have been dropped
[93104.516163] cdc_ether 2-2.1:2.0 enp0s20f0u2u1c2: kevent 11 may have been dropped
[93104.580163] cdc_ether 2-2.1:2.0 enp0s20f0u2u1c2: kevent 11 may have been dropped
[93104.644052] cdc_ether 2-2.1:2.0 enp0s20f0u2u1c2: kevent 11 may have been dropped
[93104.708012] cdc_ether 2-2.1:2.0 enp0s20f0u2u1c2: kevent 11 may have been dropped
[93109.188149] net_ratelimit: 69 callbacks suppressed
[93109.188152] cdc_ether 2-2.1:2.0 enp0s20f0u2u1c2: kevent 11 may have been dropped
[93109.252163] cdc_ether 2-2.1:2.0 enp0s20f0u2u1c2: kevent 11 may have been dropped
[93109.316139] cdc_ether 2-2.1:2.0 enp0s20f0u2u1c2: kevent 11 may have been dropped
[93109.380162] cdc_ether 2-2.1:2.0 enp0s20f0u2u1c2: kevent 11 may have been dropped
[93109.444151] cdc_ether 2-2.1:2.0 enp0s20f0u2u1c2: kevent 11 may have been dropped
[93109.507995] cdc_ether 2-2.1:2.0 enp0s20f0u2u1c2: kevent 11 may have been dropped
[93109.572162] cdc_ether 2-2.1:2.0 enp0s20f0u2u1c2: kevent 11 may have been dropped
[93109.636168] cdc_ether 2-2.1:2.0 enp0s20f0u2u1c2: kevent 11 may have been dropped
[93109.700115] cdc_ether 2-2.1:2.0 enp0s20f0u2u1c2: kevent 11 may have been dropped
[93109.764055] cdc_ether 2-2.1:2.0 enp0s20f0u2u1c2: kevent 11 may have been dropped
[93114.244146] net_ratelimit: 69 callbacks suppressed
[93114.244149] cdc_ether 2-2.1:2.0 enp0s20f0u2u1c2: kevent 11 may have been dropped
[93114.307991] cdc_ether 2-2.1:2.0 enp0s20f0u2u1c2: kevent 11 may have been dropped
[93114.372170] cdc_ether 2-2.1:2.0 enp0s20f0u2u1c2: kevent 11 may have been dropped
[93114.436163] cdc_ether 2-2.1:2.0 enp0s20f0u2u1c2: kevent 11 may have been dropped
[93114.500162] cdc_ether 2-2.1:2.0 enp0s20f0u2u1c2: kevent 11 may have been dropped
[93114.564014] cdc_ether 2-2.1:2.0 enp0s20f0u2u1c2: kevent 11 may have been dropped
[93114.628126] cdc_ether 2-2.1:2.0 enp0s20f0u2u1c2: kevent 11 may have been dropped
[93114.692147] cdc_ether 2-2.1:2.0 enp0s20f0u2u1c2: kevent 11 may have been dropped
[93114.755994] cdc_ether 2-2.1:2.0 enp0s20f0u2u1c2: kevent 11 may have been dropped
[93114.820169] cdc_ether 2-2.1:2.0 enp0s20f0u2u1c2: kevent 11 may have been dropped
```

```
16.09.git.787d61d (Flounder)

System Information
        Manufacturer: Dell Inc.
        Product Name: XPS 15 9550
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20815
