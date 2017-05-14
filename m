From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clamav does not work
Date: Sun, 14 May 2017 18:42:58 +0000
Message-ID: <25785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25785
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any ideas?

$ clamscan
LibClamAV Error: cl_load(): No such file or directory: /nix/store/jvp7kxb912hnkn4ap6zwk0rhdyzhhdd4-clamav-0.99.2/share/clamav
ERROR: Can't get file status

----------- SCAN SUMMARY -----------
Known viruses: 0
Engine version: 0.99.2
Scanned directories: 0
Scanned files: 0
Infected files: 0
Data scanned: 0.00 MB
Data read: 0.00 MB (ratio 0.00:1)
Time: 0.000 sec (0 m 0 s)

$ nixos-version 
17.03.1152.22da5d0246 (Gorilla)

$ systemctl |grep clam


$ find /nix/store/jvp7kxb912hnkn4ap6zwk0rhdyzhhdd4-clamav-0.99.2/share/clamav
find: ‘/nix/store/jvp7kxb912hnkn4ap6zwk0rhdyzhhdd4-clamav-0.99.2/share/clamav’: No such file or directory

$ find /nix/store/jvp7kxb912hnkn4ap6zwk0rhdyzhhdd4-clamav-0.99.2/share/
/nix/store/jvp7kxb912hnkn4ap6zwk0rhdyzhhdd4-clamav-0.99.2/share/
/nix/store/jvp7kxb912hnkn4ap6zwk0rhdyzhhdd4-clamav-0.99.2/share/man
/nix/store/jvp7kxb912hnkn4ap6zwk0rhdyzhhdd4-clamav-0.99.2/share/man/man5
/nix/store/jvp7kxb912hnkn4ap6zwk0rhdyzhhdd4-clamav-0.99.2/share/man/man5/freshclam.conf.5.gz
/nix/store/jvp7kxb912hnkn4ap6zwk0rhdyzhhdd4-clamav-0.99.2/share/man/man5/clamd.conf.5.gz
/nix/store/jvp7kxb912hnkn4ap6zwk0rhdyzhhdd4-clamav-0.99.2/share/man/man5/clamav-milter.conf.5.gz
/nix/store/jvp7kxb912hnkn4ap6zwk0rhdyzhhdd4-clamav-0.99.2/share/man/man1
/nix/store/jvp7kxb912hnkn4ap6zwk0rhdyzhhdd4-clamav-0.99.2/share/man/man1/clamdtop.1.gz
/nix/store/jvp7kxb912hnkn4ap6zwk0rhdyzhhdd4-clamav-0.99.2/share/man/man1/freshclam.1.gz
/nix/store/jvp7kxb912hnkn4ap6zwk0rhdyzhhdd4-clamav-0.99.2/share/man/man1/clambc.1.gz
/nix/store/jvp7kxb912hnkn4ap6zwk0rhdyzhhdd4-clamav-0.99.2/share/man/man1/clamconf.1.gz
/nix/store/jvp7kxb912hnkn4ap6zwk0rhdyzhhdd4-clamav-0.99.2/share/man/man1/clamdscan.1.gz
/nix/store/jvp7kxb912hnkn4ap6zwk0rhdyzhhdd4-clamav-0.99.2/share/man/man1/sigtool.1.gz
/nix/store/jvp7kxb912hnkn4ap6zwk0rhdyzhhdd4-clamav-0.99.2/share/man/man1/clamscan.1.gz
/nix/store/jvp7kxb912hnkn4ap6zwk0rhdyzhhdd4-clamav-0.99.2/share/man/man1/clamsubmit.1.gz
/nix/store/jvp7kxb912hnkn4ap6zwk0rhdyzhhdd4-clamav-0.99.2/share/man/man8
/nix/store/jvp7kxb912hnkn4ap6zwk0rhdyzhhdd4-clamav-0.99.2/share/man/man8/clamd.8.gz
/nix/store/jvp7kxb912hnkn4ap6zwk0rhdyzhhdd4-clamav-0.99.2/share/man/man8/clamav-milter.8.gz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25785
