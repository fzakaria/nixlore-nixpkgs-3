From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/systemd: install sysctl snippets
Date: Sun, 18 Aug 2019 01:40:54 +0000
Message-ID: <66482.c522283411@nixpkgs.nixlore.dev>
In-Reply-To: <66482@nixpkgs.nixlore.dev>
References: <66482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66482#issuecomment-522283411
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found it impossible to suggest this, but my personal preference found this part to read pretty like this
```diff
diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
index f9363561bdc..3ae0492ebfa 100644
--- a/nixos/doc/manual/release-notes/rl-1909.xml
+++ b/nixos/doc/manual/release-notes/rl-1909.xml
@@ -435,13 +435,26 @@
    </listitem>
    <listitem>
      <para>
-       We now install the sysctl snippets shipped with systemd. Apart from enabling loose reverse path
-       filtering and source routing filtering, this enables <literal>fq_codel</literal> as a packet
-       scheduler to fight bufferbloat, and configures the kernel to pass coredumps to
-       <literal>systemd-coredump</literal>.
-       These sysctl snippets can be found in <literal>/etc/sysctl.d/50-*.conf</literal>,
-       and overridden via <link linkend="opt-boot.kernel.sysctl">boot.kernel.sysctl</link>
-       (which will place the parameters in <literal>/etc/sysctl.d/60-nixos.conf</literal>).
+       We now install the sysctl snippets that are shipped with systemd.
+       <itemizedlist>
+        <para>This enables:</para>
+        <listitem>
+          <para>Loose reverse path filtering</para>
+        </listitem>
+        <listitem>
+          <para>Source routing filtering</para>
+        </listitem>
+        <listitem>
+         <para>
+          <literal>fq_codel</literal> as a packet scheduler (this helps to fight bufferbloat)
+         </para>
+        </listitem>
+       </itemizedlist>
+
+       And configures the kernel to pass its coredumps to <literal>systemd-coredump</literal>.
+       The sysctl snippets that are shipped with systemd can be found in <literal>/etc/sysctl.d/50-*conf</literal> and can
+       be overridden with the <link linkend="opt-boot.kernel.sysctl">boot.kernel.sysctl</link> option.
+       Note these overrides still go into <literal>/etc/sysctl.d/60-nixos.conf</literal>.
      </para>
    </listitem>
    <listitem>

```
![Screenshot from 2019-08-17 21 40 10](https://user-images.githubusercontent.com/28888242/63219059-a78e6580-c137-11e9-8c3b-5c899de73803.png)
