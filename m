From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] 3proxy: init at 0.8.13
Date: Thu, 19 Dec 2019 21:42:01 +0000
Message-ID: <67507.c567688345@nixpkgs.nixlore.dev>
In-Reply-To: <67507@nixpkgs.nixlore.dev>
References: <67507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67507#issuecomment-567688345
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixos manual currently fails to build because of that:
```
⇒  nix-build nixos/release.nix -A manual.x86_64-linux
these derivations will be built:
  /nix/store/66fgw6v1w9qmb1f3bp8i45w0jisppjnj-nixos-manual-combined.drv
  /nix/store/wiwciawbfr5i0lmskyi0vhmpdg0p6z4f-manual-olinkdb.drv
  /nix/store/n5kmhmlzpf5jr5p7yb1za20q0pc0xkj5-nixos-manual-html.drv
building '/nix/store/66fgw6v1w9qmb1f3bp8i45w0jisppjnj-nixos-manual-combined.drv'...

manual-combined.xml:19885: element para: Relax-NG validity error : Did not expect element para there
 19881    </para></listitem>
 19882    <listitem><para>
 19883      <literal>"strong"</literal>: authentication by username/password. If user is not registered his access is denied regardless of ACLs.
 19884    </para></listitem>
 19885  </itemizedlist></para><para>Double authentication is possible, e.g.
 19886  <para>
 19887    {

manual-combined.xml:19885: element para: Relax-NG validity error : Expecting element example, got para
 19881    </para></listitem>
 19882    <listitem><para>
 19883      <literal>"strong"</literal>: authentication by username/password. If user is not registered his access is denied regardless of ACLs.
 19884    </para></listitem>
 19885  </itemizedlist></para><para>Double authentication is possible, e.g.
 19886  <para>
 19887    {

manual-combined.xml:19885: element para: Relax-NG validity error : Expecting element bridgehead, got para
 19881    </para></listitem>
 19882    <listitem><para>
 19883      <literal>"strong"</literal>: authentication by username/password. If user is not registered his access is denied regardless of ACLs.
 19884    </para></listitem>
 19885  </itemizedlist></para><para>Double authentication is possible, e.g.
 19886  <para>
 19887    {

manual-combined.xml:19885: element para: Relax-NG validity error : Element para has extra content: text
 19881    </para></listitem>
 19882    <listitem><para>
 19883      <literal>"strong"</literal>: authentication by username/password. If user is not registered his access is denied regardless of ACLs.
 19884    </para></listitem>
 19885  </itemizedlist></para><para>Double authentication is possible, e.g.
 19886  <para>
 19887    {

manual-combined.xml:19885: element para: Relax-NG validity error : Expecting element annotation, got para
 19881    </para></listitem>
 19882    <listitem><para>
 19883      <literal>"strong"</literal>: authentication by username/password. If user is not registered his access is denied regardless of ACLs.
 19884    </para></listitem>
 19885  </itemizedlist></para><para>Double authentication is possible, e.g.
 19886  <para>
 19887    {

manual-combined.xml fails to validate
builder for '/nix/store/66fgw6v1w9qmb1f3bp8i45w0jisppjnj-nixos-manual-combined.drv' failed with exit code 3
cannot build derivation '/nix/store/n5kmhmlzpf5jr5p7yb1za20q0pc0xkj5-nixos-manual-html.drv': 1 dependencies couldn't be built
error: build of '/nix/store/n5kmhmlzpf5jr5p7yb1za20q0pc0xkj5-nixos-manual-html.drv' failed
```
