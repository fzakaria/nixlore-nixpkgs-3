From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: default `nix.useSandbox` to `true`.
Date: Wed, 01 Aug 2018 18:06:16 +0000
Message-ID: <44190.rc206978260@nixpkgs.nixlore.dev>
In-Reply-To: <44190.patch.4f6df27aee0a@nixpkgs.nixlore.dev>
References: <44190@nixpkgs.nixlore.dev> <44190.patch.4f6df27aee0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44190#discussion_r206978260
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1809.xml b/nixos/doc/manual/release-notes/rl-1809.xml
> @@ -370,7 +370,9 @@ inherit (pkgs.nixos {
>        <varname>s6-dns</varname>, <varname>s6-networking</varname>,
>        <varname>s6-linux-utils</varname> and <varname>s6-portable-utils</varname> respectively.
>      </para>
> -   </listitem>
> +  </listitem>
> +  <listitem>
> +    <para>The module option <option>nix.useSandbox</option> is now defaulted to <literal>true</literal>.

I got the following error:
```
release-notes/rl-1809.xml:376: parser error : Opening and ending tag mismatch: para line 375 and itemizedlist
  </itemizedlist>
                 ^
release-notes/rl-1809.xml:377: parser error : Opening and ending tag mismatch: listitem line 374 and section
 </section>
           ^
release-notes/rl-1809.xml:378: parser error : Opening and ending tag mismatch: itemizedlist line 167 and section
</section>
          ^
release-notes/rl-1809.xml:379: parser error : Premature end of data in tag section line 160

^
release-notes/rl-1809.xml:379: parser error : Premature end of data in tag section line 1

^
release-notes/release-notes.xml:11: element include: XInclude error : could not load release-notes/rl-1809.xml, and no fallback was found
```
It needs closing tags `</para></listitem>`.
