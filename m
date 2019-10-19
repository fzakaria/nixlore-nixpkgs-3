From: "Dima" <dgoldin+github@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Removing PR link and expanding a bit
Date: Sat, 19 Oct 2019 17:36:25 +0000
Message-ID: <71397.patch.a64b8c3c191a@nixpkgs.nixlore.dev>
In-Reply-To: <71397@nixpkgs.nixlore.dev>
References: <71397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71397/commits/a64b8c3c191af1317cfdc1ea4f4e5f881c4cf503
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-1909.xml | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
index a3a1bf5e7067..422b219698eb 100644
--- a/nixos/doc/manual/release-notes/rl-1909.xml
+++ b/nixos/doc/manual/release-notes/rl-1909.xml
@@ -565,11 +565,14 @@
    </listitem>
    <listitem>
      <para>
-       <literal>linux_5_1</literal>, <literal>linux_5_2</literal> and <literal>linux_5_3</literal> package
-       attributes have been removed to discourage dependence on specific non-LTS kernel versions in stable
-       NixOS releases. Please use an LTS kernel package, <literal>linux_latest</literal> or
-       <literal>linux_testing</literal>. For more details see
-       <link xlink:href="https://github.com/NixOS/nixpkgs/pull/70202">PR #70202</link>
+       Due to the short lifetime of non-LTS kernel releases package attributes like <literal>linux_5_1</literal>,
+       <literal>linux_5_2</literal> and <literal>linux_5_3</literal> have been removed to discourage dependence
+       on specific non-LTS kernel versions in stable NixOS releases.
+
+       Going forward, versioned attributes like <literal>linux_4_9</literal> will exist for LTS versions only.
+       Please use <literal>linux_latest</literal> or <literal>linux_testing</literal> if you depend on non-LTS
+       releases. Keep in mind that <literal>linux_latest</literal> and <literal>linux_testing</literal> will
+       change versions under the hood during the lifetime of a stable release and might include breaking changes.
      </para>
    </listitem>
   </itemizedlist>
