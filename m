From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Manual: make reproducible
Date: Thu, 07 Feb 2019 15:40:35 +0000
Message-ID: <55375.c461475448@nixpkgs.nixlore.dev>
In-Reply-To: <55375@nixpkgs.nixlore.dev>
References: <55375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55375#issuecomment-461475448
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that docbook has an `id.warnings` property[[1]] that indeed detects such cases.

The option emits warnings that could be turned into errors with grep if nothing else works.
There is still a strange issue with `ID recommended on partintro` wich happens four times, one for each manual part. As per the above doc, partintro contains no title and this report could be a bug.

```
$ nix-build nixos -A config.system.build.manual.manualHTML --check
checking outputs of '/nix/store/gg6801znhniwlznbfcdlm8wcrwj9qdcj-nixos-manual-html.drv'...
ID recommended on partintro
ID recommended on partintro
ID recommended on section: Basic Usage
ID recommended on section: Re-attaching to WeeChat
ID recommended on partintro
ID recommended on partintro
Writing options.html for appendix(ch-options)
Writing release-notes.html for appendix(ch-release-notes)
Writing index.html for book(book-nixos-manual)
```

See #55396 for the proper diff.


[1]: http://docbook.sourceforge.net/release/xsl/1.77.1/doc/html/id.warnings.html
