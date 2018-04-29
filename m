From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS docs: making it easier to hack on
Date: Sun, 29 Apr 2018 22:57:26 +0000
Message-ID: <39649.c385288515@nixpkgs.nixlore.dev>
In-Reply-To: <39649@nixpkgs.nixlore.dev>
References: <39649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39649#issuecomment-385288515
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK so xmllint's --format does a bad job:
```diff
-
-<para>You can disable IPv6 on a single interface using a normal sysctl (in thi
s
+  <para>You can disable IPv6 on a single interface using a normal sysctl (in t
his
 example, we use interface <varname>eth0</varname>):
 
 <programlisting>
 boot.kernel.sysctl."net.ipv6.conf.eth0.disable_ipv6" = true;
 </programlisting>
 </para>
-
-<para>As with IPv4 networking interfaces are automatically configured via
+  <para>As with IPv4 networking interfaces are automatically configured via
 DHCPv6. You can configure an interface manually:
```
Meanwhile, `tidy` does too, but in the wrong way:
```diff
-<para>For configuring a gateway, optionally with explicitly specified interfac
e:
-
-<programlisting>
-networking.defaultGateway6 = {
-  address = "fe00::1";
-  interface = "enp0s3";
-}
-</programlisting>
-</para>
+  <para>For configuring a gateway, optionally with explicitly specified
+  interface: 
+  <programlisting>networking.defaultGateway6 = { address = "fe00::1";
+  interface = "enp0s3"; }</programlisting></para>

```
