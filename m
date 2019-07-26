From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "unzip: CVE-2019-13232"
Date: Fri, 26 Jul 2019 00:49:38 +0000
Message-ID: <65393.c515266905@nixpkgs.nixlore.dev>
In-Reply-To: <65393@nixpkgs.nixlore.dev>
References: <65393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65393#issuecomment-515266905
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to @delroth, here's the eval link https://hydra.nixos.org/eval/1532256?full=1#tabs-now-fail

Now, a bunch of those new failures are from depending on things now failing. Let's filter these out (using the browser's dev console).

```
$('img.build-status[alt^="Dependency"]').parent().parent().remove()
$("#tabs-now-fail .table tr").length
```

297, this includes the table header, 296 newly failing builds. Of those, only a handful are not related to the zip bomb detection, the overwhelming majority is. In addition, I think it's likely that other failures from the list would have failed the check if it wasn't that they depended on a now failing build.

+1 for reverting.
