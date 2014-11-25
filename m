From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Github does not highlight Nix anymore
Date: Tue, 25 Nov 2014 13:45:15 +0000
Message-ID: <5109.c64401052@nixpkgs.nixlore.dev>
In-Reply-To: <5109@nixpkgs.nixlore.dev>
References: <5109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5109#issuecomment-64401052
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a first stab at Sublime yesterday, and below is the YAML I have so
far.

Terrible Sublime docs are here:
http://docs.sublimetext.info/en/latest/extensibility/syntaxdefs.html

Better Textmate docs:
http://manual.macromates.com/en/language_grammars

Work in progress, but it already works a bit. Would like a BNF to syntax
convertor, I'm looking at https://code.google.com/p/autohighlight/.

# [PackageDev] target_format: plist, ext: tmLanguage

---

name: Nix
scopeName: source.nix
fileTypes: [ "nix" ]
uuid: 0514fd5f-acb6-436d-b42c-7643e6d36c8f

patterns:

# \- match: "\b[a-zA-Z\_][a-zA-Z0-9\_\'\-]*"

# name: "id.nix"
- name: "comment.nix"
  begin: "\/\_"
  end: "\_\/"
- name: "comment.nix"
  match: "#.*"
- name: "string.multi.nix"
  begin: "''"
  end: "''"
- name: "string.single.nix"
  match: "\"[^\"]*\""
- name: "string.url.nix"
  match: "[a-zA-Z0-9\.\_\-\+]*(\/[a-zA-Z0-9\.\_\-\+]+)+"
- name: "keyword.operator.nix"
  match:
  "(\.|!|-|==|!=|\<|\<=|\>|\>=|&&|\|\||-\>|//|\?|\+|-|\*|/|\+\+|:|=|;)"
- name: "keyword.other.nix"
  match: "\b(or|let|in|if|then|else|rec|inherit|import)\b"

On Tue Nov 25 2014 at 2:26:43 PM Domen Kožar notifications@github.com
wrote:

> Unfortunately not. @aroben https://github.com/aroben we'd love to get
> Nix support back into github. Are there any docs how to write grammar for
> TextMate/Sublime/Atom?
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/5109#issuecomment-64398810.
