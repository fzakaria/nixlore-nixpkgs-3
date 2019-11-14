From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Documentation fix: installing-pxe.xml now has a bullet list
Date: Thu, 14 Nov 2019 22:01:39 +0000
Message-ID: <64254.c554100698@nixpkgs.nixlore.dev>
In-Reply-To: <64254@nixpkgs.nixlore.dev>
References: <64254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64254#issuecomment-554100698
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the contribution @epitron and welcome around here since it seems to be a first PR. :)

We have a [manual section describing how to build the manual](https://nixos.org/nixos/manual/index.html#sec-writing-docs-building-the-manual) to check changes.
I'm getting errors during make, first one is
```console
./installation/installing-pxe.xml: Not feasibly valid:
Line 25:
    22   <para>
    23    This will create a <literal>result</literal> directory containing: 
    24     
    25    <listitem>
    26     <para>
    27       <literal>bzImage</literal> – the Linux kernel 
    28     </para>
     error: element "listitem" not allowed here;
```
(error is on line 25)

It seems you are not opening the `orderedlist` ?

---

Side note: use the provided template when opening a PR and check what you can.
Even for a doc-only contrib, it tells us what you tested. It also refers you to CONTRIBUTING.md :)
