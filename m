From: "jeaye" <jeaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Harden ssh config defaults and remove old host key support
Date: Sat, 18 Nov 2017 23:17:43 +0000
Message-ID: <31763.rc151850363@nixpkgs.nixlore.dev>
In-Reply-To: <31763.rc151792727@nixpkgs.nixlore.dev>
References: <31763@nixpkgs.nixlore.dev> <31763.rc151792727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31763#discussion_r151850363
X-GitHub-Login: jeaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -363,14 +358,21 @@ in
>            HostKey ${k.path}
>          '')}
>  
> -        # Allow DSA client keys for now. (These were deprecated
> -        # in OpenSSH 7.0.)
> -        PubkeyAcceptedKeyTypes +ssh-dss

```diff
diff --git a/nixos/doc/manual/release-notes/rl-1803.xml b/nixos/doc/manual/release-notes/rl-1803.xml
index c1fe692cee..8bc9cd9133 100644
--- a/nixos/doc/manual/release-notes/rl-1803.xml
+++ b/nixos/doc/manual/release-notes/rl-1803.xml
@@ -72,6 +72,16 @@ following incompatible changes:</para>
       <option>services.pgmanage</option>.
     </para>
   </listitem>
+  <listitem>
+    <para>
+      The OpenSSH service no longer enables support for DSA keys by default,
+      which could cause a system lock out. DSA support was
+      <link xlink:href="https://www.openssh.com/legacy.html">deprecated in OpenSSH 7.0</link>,
+      due to it being too weak. To re-enable support, add
+      <literal>PubkeyAcceptedKeyTypes +ssh-dss</literal> to the end of your
+      <option>services.openssh.extraConfig</option>.
+    </para>
+  </listitem>
 </itemizedlist>
 
 </section>
```
Look reasonable?
