From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd journal is no longer readable by users in "systemd-journal" group
Date: Sat, 07 Jun 2014 21:32:22 +0000
Message-ID: <2865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2865
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today I noticed that my user, which is in the "systemd-journal" group, cannot read the journal.

Looking at the file permissions, I see that that newer logs are owned by the "root"  group rather than "systemd-journal":

```
$ ls -lrt /var/log/journal/5d9c8dbc3f914703b08dc91c35f183c8/
total 4280740
-rw-r-----+ 1 root smbguest          3739648 Jul 18  2013 user-1005.journal
-rw-r-----  1 root systemd-journal 117551104 Mar 11 19:39 system@69d31cef7afd466984e6ece51a428728-0000000003e5b6c0-0004f455de1305e5.journal
-rw-r-----  1 root systemd-journal 117690368 Mar 11 23:27 system@69d31cef7afd466984e6ece51a428728-0000000003e85af4-0004f4590be5c3b2.journal
-rw-r-----  1 root systemd-journal 117796864 Mar 12 03:13 system@69d31cef7afd466984e6ece51a428728-0000000003eafe96-0004f45c383a3996.journal
-rw-r-----  1 root systemd-journal 117592064 Mar 12 07:01 system@69d31cef7afd466984e6ece51a428728-0000000003eda306-0004f45f62cfe838.journal
-rw-r-----  1 root systemd-journal 117600256 Mar 12 10:49 system@69d31cef7afd466984e6ece51a428728-0000000003f04779-0004f462905c728a.journal
-rw-r-----  1 root systemd-journal 117567488 Mar 12 14:38 system@69d31cef7afd466984e6ece51a428728-0000000003f2ec14-0004f465bf45f339.journal
-rw-r-----  1 root systemd-journal 117592064 Mar 12 18:26 system@69d31cef7afd466984e6ece51a428728-0000000003f5906e-0004f468f22a7d96.journal
-rw-r-----  1 root systemd-journal 117571584 Mar 12 22:14 system@69d31cef7afd466984e6ece51a428728-0000000003f834c8-0004f46c245e4495.journal
-rw-r-----+ 1 root systemd-journal   3743744 Mar 12 22:14 user-1000@69d31cef7afd466984e6ece51a428728-0000000003fa4dd6-0004f46eb7cbee74.journal
-rw-r-----  1 root systemd-journal 117501952 Mar 13 02:04 system@69d31cef7afd466984e6ece51a428728-0000000003fad82f-0004f46f540cdd4a.journal
-rw-r-----  1 root systemd-journal 117817344 Mar 13 05:54 system@69d31cef7afd466984e6ece51a428728-0000000003fd7b5b-0004f47289b3f058.journal
-rw-r-----  1 root systemd-journal 117571584 Mar 13 09:45 system@69d31cef7afd466984e6ece51a428728-0000000004001fd4-0004f475bf4a6f74.journal
-rw-r-----  1 root systemd-journal 117600256 Mar 13 13:36 system@69d31cef7afd466984e6ece51a428728-000000000402c42f-0004f478f9458950.journal
-rw-r-----  1 root systemd-journal 117530624 Mar 13 17:26 system@69d31cef7afd466984e6ece51a428728-00000000040568b8-0004f47c32735ab3.journal
-rw-r-----  1 root systemd-journal 117592064 Mar 13 21:17 system@69d31cef7afd466984e6ece51a428728-0000000004080d08-0004f47f6beb6c49.journal
-rw-r-----  1 root systemd-journal 117567488 Mar 14 01:08 system@69d31cef7afd466984e6ece51a428728-00000000040ab166-0004f482a5a8a1f0.journal
-rw-r-----  1 root systemd-journal 117710848 Mar 14 04:58 system@69d31cef7afd466984e6ece51a428728-00000000040d5573-0004f485de2c491c.journal
-rw-r-----  1 root systemd-journal 117547008 Mar 14 08:49 system@69d31cef7afd466984e6ece51a428728-00000000040ff967-0004f489138d5256.journal
-rw-r-----  1 root systemd-journal 117571584 Mar 14 12:40 system@69d31cef7afd466984e6ece51a428728-0000000004129d79-0004f48c4d860c7a.journal
-rw-r-----  1 root systemd-journal 117600256 Mar 14 16:30 system@69d31cef7afd466984e6ece51a428728-00000000041541ea-0004f48f87fafe8c.journal
-rw-r-----  1 root systemd-journal 117600256 Mar 14 20:21 system@69d31cef7afd466984e6ece51a428728-000000000417e676-0004f492c1a189f7.journal
-rw-r-----  1 root systemd-journal 117727232 Mar 15 00:08 system@69d31cef7afd466984e6ece51a428728-00000000041a8b00-0004f495fb303f1b.journal
-rw-r-----  1 root systemd-journal 117739520 Mar 15 03:58 system@69d31cef7afd466984e6ece51a428728-00000000041d2bb4-0004f49924c8bcda.journal
-rw-r-----  1 root systemd-journal 117571584 Mar 15 07:49 system@69d31cef7afd466984e6ece51a428728-00000000041fcfc2-0004f49c5bcf11ec.journal
-rw-r-----  1 root systemd-journal 117604352 Mar 15 11:39 system@69d31cef7afd466984e6ece51a428728-00000000042273de-0004f49f9539586a.journal
-rw-r-----  1 root systemd-journal 117600256 Mar 15 15:30 system@69d31cef7afd466984e6ece51a428728-000000000425169f-0004f4a2cb548d25.journal
-rw-r-----  1 root systemd-journal 117997568 Mar 15 19:20 system@69d31cef7afd466984e6ece51a428728-000000000427bb20-0004f4a606cbe83e.journal
-rw-r-----  1 root systemd-journal 117706752 Mar 15 23:10 system@69d31cef7afd466984e6ece51a428728-00000000042a5fa0-0004f4a93c96b3b8.journal
-rw-r-----  1 root systemd-journal 117985280 Mar 16 02:59 system@69d31cef7afd466984e6ece51a428728-00000000042d0330-0004f4ac7330807e.journal
-rw-r-----  1 root systemd-journal 117694464 Mar 16 06:49 system@69d31cef7afd466984e6ece51a428728-00000000042fa670-0004f4afa5f2111a.journal
-rw-r-----  1 root systemd-journal 117669888 Mar 16 10:41 system@69d31cef7afd466984e6ece51a428728-0000000004324a5d-0004f4b2df79bf9d.journal
-rw-r-----  1 root systemd-journal 104779776 Mar 16 14:01 system@0004f4b8e5f20bdb-ce70315fba79d2ad.journal~
-rw-r-----  1 root systemd-journal 117219328 Mar 31 08:55 system@bd91bd1018a947538be30cbb4d4ff740-0000000000000001-0004f4b8e5bcf4a4.journal
-rw-r-----+ 1 root systemd-journal   3805184 Mar 31 08:55 user-1000@bd91bd1018a947538be30cbb4d4ff740-00000000000006b5-0004f4b8e86bd974.journal
-rw-r-----  1 root systemd-journal  33628160 Apr  5 14:51 system@0004f64b16b3a322-8496a8a25377a3d8.journal~
-rw-r-----  1 root systemd-journal   4763648 Apr  5 15:11 system@0004f64b5dcf57fa-45a5e68448b139ff.journal~
-rw-r-----  1 root systemd-journal  17256448 Apr  8 21:44 system@0004f68d35c3f2e9-b7fa1a83fb67cf03.journal~
-rw-r-----  1 root systemd-journal   5619712 Apr  8 21:53 system@0004f68d55684c51-c9a86639b9ffbc50.journal~
-rw-r-----  1 root systemd-journal   4751360 Apr  9 19:20 system@0004f69f51286d7f-b96b2d91cd16ae83.journal~
-rw-r-----  1 root systemd-journal 134217728 May  1 01:05 system@409c9833c80f4a3f9bcd5ce791768874-0000000000000001-0004f69f51201303.journal
-rw-r-----+ 1 root systemd-journal   8388608 May  1 01:05 user-1000@bd91bd1018a947538be30cbb4d4ff740-000000000002d852-0004f5ff87f6b151.journal
-rw-r-----  1 root root            134217728 May 20 05:55 system@409c9833c80f4a3f9bcd5ce791768874-0000000000065d44-0004f84a946ebdab.journal
-rw-r-----+ 1 root root              8388608 May 20 05:55 user-1000@bd91bd1018a947538be30cbb4d4ff740-00000000000713fc-0004f87bd9c5408d.journal
-rw-r-----  1 root root             41943040 May 25 20:27 system@0004fa3d9cd242c1-1fd1f42673c7a682.journal~
-rw-r-----  1 root root              8388608 May 25 20:27 system@0004fa3d9e74751a-db861744672e7359.journal~
-rw-r-----  1 root root              8388608 May 26 19:19 system@0004fa50c6e208d6-1ba2405cb508c5bf.journal~
-rw-r-----  1 root root              8388608 May 26 19:19 system@0004fa50c9f10a6a-970e52177e9e2524.journal~
-rw-r-----  1 root root              8388608 May 26 23:01 system@0004fa53e2609acb-c534d9a83b5214a6.journal~
-rw-r-----  1 root root              8388608 May 26 23:02 system@0004fa53e4698b7d-5e5207c1c0288a33.journal~
-rw-r-----  1 root root             16777216 May 28 22:39 system@0004fa7bcf676ce0-01e27bf10417b8c0.journal~
-rw-r-----  1 root root              8388608 May 28 22:40 system@0004fa7bd1f3fbfd-2e6be498b394aea2.journal~
-rw-r-----  1 root root             25165824 May 31 09:46 system@0004faad5b7f02ee-686487f3946fb678.journal~
-rw-r-----  1 root root              8388608 May 31 09:46 system@0004faad5bb36ee8-46f065575c44552d.journal~
-rw-r-----  1 root root              8388608 May 31 09:47 system@0004faad5e0f6bb3-8c5d4ace6efd3697.journal~
-rw-r-----+ 1 root root              8388608 May 31 09:52 user-78.journal
-rw-r-----+ 1 root root             41943040 Jun  7 23:24 user-1000.journal
-rw-r-----  1 root root             67108864 Jun  7 23:25 system.journal
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2865
