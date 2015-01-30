From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] default applications for xserver specified by mime types
Date: Fri, 30 Jan 2015 21:55:27 +0000
Message-ID: <5966.c72277018@nixpkgs.nixlore.dev>
In-Reply-To: <5966@nixpkgs.nixlore.dev>
References: <5966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5966#issuecomment-72277018
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra  at least in E19 and i3 (that I tested), that way is not really working that well - well its not. Probably because new entries can not be auto-added to `$out/share/applications/mimeapps.list` because it is read-only.
`defaults.list` should be deprecated but some desktop managers still use it... otherwise `defaults.list` == `mimeapps.list`.

```
The modern method to start applications is using Desktop entries. This way, programs can advertise which kind of files (to be exact: what MIME-types) they can open. For instance, gimp.desktop states MimeType=image/bmp;image/gif;....

freedesktop.org recommends how to specify default (preferred) applications for MIME-types in their Association between MIME types and applications standard. This involves writing into files called mimeapps.list
```

Taken from: https://wiki.archlinux.org/index.php/Default_applications

Entries inside `mimeapps.list` and those mimetype entries inside `.desktop` files are not solving the same problem. `mimeapps.list` are setting default apps. And entries inside `.desktop` files are there for desktop managers or various apps for the way of knowing what apps can open what files. There is one more file that I should mention... `~/.local/share/applications/defaults.list`, when you open an app that is inside `$out/share/applications/defaults.list` it will copy that entry to the file (`~/.local/share/applications/defaults.list`) inside your home. The result is that we get deterministic way to set default apps for specific file types, which is what I was looking for.
As far as I tested this pull request, it works in E19 and KDE5.
