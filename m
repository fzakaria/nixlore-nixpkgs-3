From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Some more notes about possible regressions
Date: Mon, 11 Feb 2019 21:44:07 +0000
Message-ID: <55583.patch.47f4d41bcd3a@nixpkgs.nixlore.dev>
In-Reply-To: <55583@nixpkgs.nixlore.dev>
References: <55583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55583/commits/47f4d41bcd3ad0c649b0af5729842640fe3e3a5b
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-1903.xml | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
index 1ba91e47acb2..a1728e696bf7 100644
--- a/nixos/doc/manual/release-notes/rl-1903.xml
+++ b/nixos/doc/manual/release-notes/rl-1903.xml
@@ -520,8 +520,12 @@
      The <literal>intel</literal> driver has been removed from the default list of
      <link linkend="opt-services.xserver.videoDrivers">X.org video drivers</link>.
      The <literal>modesetting</literal> driver should take over automatically,
-     it is better maintained upstream and has less problems with advanced features.
+     it is better maintained upstream and has less problems with advanced X11 features.
      Some performance regressions on some GPU models might happen.
+     OpenCL and VA-API applications might also break.
+     Users who need this functionality more than multi-output XRandR are advised
+     to add `intel` to `videoDrivers` and report an issue (or provide additional
+     details in an existing one)
     </para>
    </listitem>
   </itemizedlist>
