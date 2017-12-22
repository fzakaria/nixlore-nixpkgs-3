From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_skype_=E2=80=94_wrong_.deb_or_sha256?=
Date: Fri, 22 Dec 2017 19:27:01 +0000
Message-ID: <32977.c353660985@nixpkgs.nixlore.dev>
In-Reply-To: <32977@nixpkgs.nixlore.dev>
References: <32977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32977#issuecomment-353660985
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm hash has changed, here's a comparison of the two deb's:

```
$ diffoscope /nix/store/pa5n2mwv63hz3f9l6ij8kig0sycrxx22-skypeforlinux_5.5.0.1_amd64.deb /nix/store/b6c6ssr4wghyv3z9zq8lv5nira439hi7-skypeforlinux_5.5.0.1_amd64.deb
--- /nix/store/pa5n2mwv63hz3f9l6ij8kig0sycrxx22-skypeforlinux_5.5.0.1_amd64.deb
+++ /nix/store/b6c6ssr4wghyv3z9zq8lv5nira439hi7-skypeforlinux_5.5.0.1_amd64.deb
├── file list
│ @@ -1,4 +1,5 @@
│  -rw-r--r--   0        0        0        4 2017-09-22 14:36:43.000000 debian-binary
│  -rw-r--r--   0        0        0     3791 2017-09-22 14:36:43.000000 control.tar.gz
│  -rw-r--r--   0        0        0 53932764 2017-09-22 14:38:49.000000 data.tar.xz
│  -rw-r--r--   0        0        0      926 2017-09-22 15:50:21.000000 _gpgbuilder
│ +-rw-r--r--   0        0        0     1017 2017-12-11 16:31:08.000000 _gpgbuilder0
```

I get the same hash as given above, seems like a simple PR is in order (which should be backported to 17.09).

@comonoid would you create a PR with the new hash?
