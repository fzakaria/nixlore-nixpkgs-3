From: "Robin Palotai" <palotai.robin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Clarify nixos-test screenshot name.
Date: Mon, 14 Oct 2019 13:00:09 +0000
Message-ID: <71123.patch.2f62d9a97a76@nixpkgs.nixlore.dev>
In-Reply-To: <71123@nixpkgs.nixlore.dev>
References: <71123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71123/commits/2f62d9a97a767a7515be9469b07c266230ceb5fd
X-GitHub-Login: robinp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to use a dash in the name, which resulted in a weird error.
---
 nixos/doc/manual/development/writing-nixos-tests.xml | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/doc/manual/development/writing-nixos-tests.xml b/nixos/doc/manual/development/writing-nixos-tests.xml
index 6be2d0a4d231..d0c219a87381 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.xml
+++ b/nixos/doc/manual/development/writing-nixos-tests.xml
@@ -183,6 +183,13 @@ startAll;
       Take a picture of the display of the virtual machine, in PNG format. The
       screenshot is linked from the HTML log.
      </para>
+     <note>
+      <para>
+       Using characters from the <literal>\w</literal> regex class in the
+       screenshot name will place the screenshot in the build result directory,
+       otherwise interpreted as an absolute path on the host machine.
+      </para>
+     </note>
     </listitem>
    </varlistentry>
    <varlistentry>
