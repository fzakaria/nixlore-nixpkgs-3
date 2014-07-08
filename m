From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Most new journal files not owned by the systemd-journal group
Date: Tue, 08 Jul 2014 17:55:44 +0000
Message-ID: <3212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3212
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From `SYSTEMD-JOURNALD.SERVICE(8)`:

> Journal files are, by default, owned and readable by the "systemd-journal" system group

```
$ ls -l /var/log/journal/*
total 3924416
-rw-r-----+ 1 root systemd-journal  50794496 Jan 24 17:50 system@0004f0bf2fc210ba-91694cea84f9f1ca.journal~
-rw-r-----+ 1 root systemd-journal   6324224 Jan 25 15:10 system@0004f0d1100bdbb2-60d4e26d32d598f7.journal~
-rw-r-----+ 1 root systemd-journal  11223040 Jan 29 08:51 system@0004f11c3e5be4bb-dbf6695799e2848a.journal~
-rw-r-----+ 1 root systemd-journal  23547904 Feb  5 20:03 system@0004f1b27277ae7f-66b3f0c434b540b9.journal~
-rw-r-----+ 1 root systemd-journal  23056384 Feb 13 06:22 system@0004f247e6e2e218-550e0207487bb4e2.journal~
-rw-r-----+ 1 root systemd-journal  14893056 Feb 14 16:13 system@0004f264478c6fb7-f23e875f31c3bc2a.journal~
-rw-r-----+ 1 root systemd-journal  17260544 Feb 18 12:16 system@0004f2b1709ea989-4f2e909b5fae71c3.journal~
-rw-r-----+ 1 root systemd-journal  29597696 Feb 26 12:21 system@0004f3526ff44423-44892d9cebdf5b1f.journal~
-rw-r-----+ 1 root systemd-journal  58720256 May  8 17:06 system@0004f8e9dbd354ef-ddc1cf5a309d11bf.journal~
-rw-r-----+ 1 root root            125829120 May 29 11:55 system@0004fa8bf3f50710-9555c4f4a3acb058.journal~
-rw-r-----+ 1 root systemd-journal 134217728 Apr 17 17:33 system@27b7d38d1fbb4e17b0af002276dfe98e-0000000000000001-0004f3526feef7d8.journal
-rw-r-----+ 1 root root            134217728 May 28 00:16 system@2890247ec054435aa99f656db486be32-0000000000000001-0004f8e9dbc3b7ed.journal
-rw-r-----+ 1 root root            134217728 May 30 09:43 system@8e701fc93b834769a9fe30b2cf4fb373-0000000000000001-0004fa8bf3f3860e.journal
-rw-r-----+ 1 root root            134217728 Jun  1 10:33 system@8e701fc93b834769a9fe30b2cf4fb373-000000000010da16-0004fa9e3aa328cc.journal
-rw-r-----+ 1 root root            134217728 Jun  3 12:57 system@8e701fc93b834769a9fe30b2cf4fb373-000000000013f46a-0004fac72810675c.journal
-rw-r-----+ 1 root root            134217728 Jun  4 12:46 system@8e701fc93b834769a9fe30b2cf4fb373-0000000000172c2b-0004faf169192cba.journal
-rw-r-----+ 1 root root            134217728 Jun  4 22:18 system@8e701fc93b834769a9fe30b2cf4fb373-00000000001a6915-0004fb05600c4b46.journal
-rw-r-----+ 1 root root            134217728 Jun  5 08:37 system@8e701fc93b834769a9fe30b2cf4fb373-00000000001d9a6b-0004fb0d5cac600d.journal
-rw-r-----+ 1 root root            134217728 Jun  5 21:40 system@8e701fc93b834769a9fe30b2cf4fb373-000000000020d6bd-0004fb1601264f6e.journal
-rw-r-----+ 1 root root            134217728 Jun  9 10:10 system@8e701fc93b834769a9fe30b2cf4fb373-000000000024124d-0004fb20f262512a.journal
-rw-r-----+ 1 root root            134217728 Jun 15 10:58 system@8e701fc93b834769a9fe30b2cf4fb373-0000000000273c3b-0004fb67c7ce53cc.journal
-rw-r-----+ 1 root root            134217728 Jun 15 22:00 system@8e701fc93b834769a9fe30b2cf4fb373-00000000002a5e08-0004fbe126024e40.journal
-rw-r-----+ 1 root root            134217728 Jun 17 12:55 system@8e701fc93b834769a9fe30b2cf4fb373-00000000002d8487-0004fbea651fc294.journal
-rw-r-----+ 1 root root            134217728 Jun 19 16:07 system@8e701fc93b834769a9fe30b2cf4fb373-000000000030ab6d-0004fc0b03c8afd5.journal
-rw-r-----+ 1 root root            134217728 Jun 22 22:47 system@8e701fc93b834769a9fe30b2cf4fb373-000000000033da2c-0004fc35ed0deb62.journal
-rw-r-----+ 1 root root            134217728 Jun 23 13:49 system@8e701fc93b834769a9fe30b2cf4fb373-000000000036f23b-0004fc77de51aa9d.journal
-rw-r-----+ 1 root root            134217728 Jun 24 21:41 system@8e701fc93b834769a9fe30b2cf4fb373-00000000003a11ab-0004fc847579106a.journal
-rw-r-----+ 1 root root            134217728 Jun 25 23:00 system@8e701fc93b834769a9fe30b2cf4fb373-00000000003d1fa4-0004fc9f2e5f28cc.journal
-rw-r-----+ 1 root root            134217728 Jun 28 14:27 system@8e701fc93b834769a9fe30b2cf4fb373-0000000000403f5f-0004fcb464d96341.journal
-rw-r-----+ 1 root root            134217728 Jun 30 13:03 system@8e701fc93b834769a9fe30b2cf4fb373-00000000004374eb-0004fce9958eaaf6.journal
-rw-r-----+ 1 root root            134217728 Jul  1 22:18 system@8e701fc93b834769a9fe30b2cf4fb373-0000000000469aa3-0004fd10a42fd58a.journal
-rw-r-----+ 1 root root            134217728 Jul  2 14:55 system@8e701fc93b834769a9fe30b2cf4fb373-000000000049aca8-0004fd2c80e887bb.journal
-rw-r-----+ 1 root root            134217728 Jul  3 14:40 system@8e701fc93b834769a9fe30b2cf4fb373-00000000004ce483-0004fd3a70043862.journal
-rw-r-----+ 1 root root            134217728 Jul  6 22:53 system@8e701fc93b834769a9fe30b2cf4fb373-000000000050115a-0004fd4e57b48f2e.journal
-rw-r-----+ 1 root root            134217728 Jul  8 12:27 system@8e701fc93b834769a9fe30b2cf4fb373-0000000000532c72-0004fd9195910113.journal
-rw-r-----+ 1 root root             25165824 Jul  8 13:54 system.journal
-rw-r-x---+ 1 root systemd-journal   7782400 Feb  5 20:43 user-1000@0004f1b301737b31-8cd44916d939a4e7.journal~
-rw-r-----+ 1 root systemd-journal  67108864 May 28 00:16 user-1000@f1666d48be9b499e9209e0a600acba35-000000000000063a-0004f1b301841594.journal
-rw-r-----+ 1 root root             16777216 May 30 09:43 user-1000@f1666d48be9b499e9209e0a600acba35-00000000000b0812-0004fa6e531a94ce.journal
-rw-r-----+ 1 root root              8388608 Jun  3 12:57 user-1000@f1666d48be9b499e9209e0a600acba35-000000000011054a-0004fa9ea8e0f4f1.journal
-rw-r-----+ 1 root root              8388608 Jun  4 12:46 user-1000@f1666d48be9b499e9209e0a600acba35-00000000001862c1-0004faf3ded8d019.journal
-rw-r-----+ 1 root root              8388608 Jun  4 22:18 user-1000@f1666d48be9b499e9209e0a600acba35-00000000001b5155-0004fb06c92cc59f.journal
-rw-r-----+ 1 root root              8388608 Jun  5 08:37 user-1000@f1666d48be9b499e9209e0a600acba35-00000000001e03be-0004fb0e093eb39a.journal
-rw-r-----+ 1 root root              8388608 Jun  5 21:40 user-1000@f1666d48be9b499e9209e0a600acba35-000000000023b2c1-0004fb19def7012a.journal
-rw-r-----+ 1 root root              8388608 Jun  9 10:10 user-1000@f1666d48be9b499e9209e0a600acba35-00000000002440b8-0004fb2165c6ce6e.journal
-rw-r-----+ 1 root root              8388608 Jun 15 10:58 user-1000@f1666d48be9b499e9209e0a600acba35-000000000028fa03-0004fb6bc6a58339.journal
-rw-r-----+ 1 root root              8388608 Jun 15 22:00 user-1000@f1666d48be9b499e9209e0a600acba35-00000000002ab4c6-0004fbe19edda78d.journal
-rw-r-----+ 1 root root              8388608 Jun 17 12:55 user-1000@f1666d48be9b499e9209e0a600acba35-00000000002e5a44-0004fbebb3fdb576.journal
-rw-r-----+ 1 root root              8388608 Jun 19 16:07 user-1000@f1666d48be9b499e9209e0a600acba35-0000000000310767-0004fc0b9fdd9835.journal
-rw-r-----+ 1 root root              8388608 Jun 22 22:47 user-1000@f1666d48be9b499e9209e0a600acba35-000000000033fda6-0004fc36179d415c.journal
-rw-r-----+ 1 root root              8388608 Jun 23 13:48 user-1000@f1666d48be9b499e9209e0a600acba35-0000000000389dff-0004fc796a78acc1.journal
-rw-r-----+ 1 root root              8388608 Jun 24 21:41 user-1000@f1666d48be9b499e9209e0a600acba35-00000000003a124c-0004fc8476539af6.journal
-rw-r-----+ 1 root root              8388608 Jun 25 23:00 user-1000@f1666d48be9b499e9209e0a600acba35-00000000003db1c9-0004fca0a89a75b6.journal
-rw-r-----+ 1 root root              8388608 Jun 28 14:27 user-1000@f1666d48be9b499e9209e0a600acba35-00000000004061d0-0004fcb4913462b9.journal
-rw-r-----+ 1 root root              8388608 Jun 30 13:03 user-1000@f1666d48be9b499e9209e0a600acba35-000000000043b27b-0004fceb4ae9ec7e.journal
-rw-r-----+ 1 root root              8388608 Jul  1 22:18 user-1000@f1666d48be9b499e9209e0a600acba35-000000000046e41c-0004fd1493263b86.journal
-rw-r-----+ 1 root root              8388608 Jul  2 14:55 user-1000@f1666d48be9b499e9209e0a600acba35-00000000004a5915-0004fd2d2adc2e0f.journal
-rw-r-----+ 1 root root              8388608 Jul  3 14:40 user-1000@f1666d48be9b499e9209e0a600acba35-00000000004cf70e-0004fd3a958786b9.journal
-rw-r-----+ 1 root root              8388608 Jul  6 22:53 user-1000@f1666d48be9b499e9209e0a600acba35-000000000050bb14-0004fd4fa8d5aa8a.journal
-rw-r-----+ 1 root root              8388608 Jul  8 12:27 user-1000@f1666d48be9b499e9209e0a600acba35-0000000000537724-0004fd9216562c77.journal
-rw-r-----+ 1 root root              8388608 Jul  8 12:31 user-1000.journal
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3212
