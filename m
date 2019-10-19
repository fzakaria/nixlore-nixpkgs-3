From: "Dima" <dgoldin+github@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] release-notes 19.09: removal of non-LTS kernel attrs
Date: Sat, 19 Oct 2019 17:36:24 +0000
Message-ID: <71397.patch.7163d3a9df35@nixpkgs.nixlore.dev>
In-Reply-To: <71397@nixpkgs.nixlore.dev>
References: <71397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71397/commits/7163d3a9df35904d0c9acc9f643fd70ee3108539
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even though the release obviously already happened, I think it might
still make sense to add a short note about the attributes not being
supported any longer (and going forward).
---
 nixos/doc/manual/release-notes/rl-1909.xml | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
index 1b7ca76c2f05..a3a1bf5e7067 100644
--- a/nixos/doc/manual/release-notes/rl-1909.xml
+++ b/nixos/doc/manual/release-notes/rl-1909.xml
@@ -563,6 +563,15 @@
        earlier version of NixOS.
      </para>
    </listitem>
+   <listitem>
+     <para>
+       <literal>linux_5_1</literal>, <literal>linux_5_2</literal> and <literal>linux_5_3</literal> package
+       attributes have been removed to discourage dependence on specific non-LTS kernel versions in stable
+       NixOS releases. Please use an LTS kernel package, <literal>linux_latest</literal> or
+       <literal>linux_testing</literal>. For more details see
+       <link xlink:href="https://github.com/NixOS/nixpkgs/pull/70202">PR #70202</link>
+     </para>
+   </listitem>
   </itemizedlist>
  </section>
 
