From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lsb_release useless on NixOS
Date: Sun, 19 Feb 2017 01:17:22 +0000
Message-ID: <22729.c280887745@nixpkgs.nixlore.dev>
In-Reply-To: <22729@nixpkgs.nixlore.dev>
References: <22729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22729#issuecomment-280887745
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you think about this?
```patch
--- a/lsb_release
+++ b/lsb_release
@@ -43,7 +43,7 @@
 
 # Defines the data files
 INFO_ROOT="/etc"                              # directory of config files
-INFO_LSB_FILE="lsb-release"                   # where to get LSB version
+INFO_LSB_FILE="os-release"                    # where to get LSB version
 INFO_DISTRIB_SUFFIX="release"                 # <distrib>-<suffix>
 ALTERNATE_DISTRIB_FILE="/etc/debian_version"  # for Debian [based distrib]
 ALTERNATE_DISTRIB_NAME="Debian"               #     "
@@ -167,6 +167,10 @@
     then
         # should init at least LSB_VERSION
         . "$INFO_ROOT/$INFO_LSB_FILE"
+        DISTRIB_ID=$ID
+        DISTRIB_DESCRIPTION=$PRETTY_NAME
+        DISTRIB_RELEASE=$VERSION_ID
+        DISTRIB_CODENAME=$(echo $VERSION | cut -d\( -f2 | cut -d\) -f1)
     fi
     [ -z "$LSB_VERSION" ] && LSB_VERSION=$MSG_NA
 }
```
Only `LSB_VERSION` is missing. It's supposed to be something like

    :core-4.1-amd64:core-4.1-noarch:cxx-4.1-amd64:cxx-4.1-noarch:desktop-4.1-amd64:desktop-4.1-noarch:languages-4.1-amd64:languages-4.1-noarch:printing-4.1-amd64:printing-4.1-noarch

I have no idea what its meaning is and I couldn't find more information about it.
