From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add a module for Emacs daemon
Date: Tue, 21 Jun 2016 09:58:01 +0000
Message-ID: <16356.c227394849@nixpkgs.nixlore.dev>
In-Reply-To: <16356@nixpkgs.nixlore.dev>
References: <16356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16356#issuecomment-227394849
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, right on both counts. This should fix the `EDITOR` variable:

```
environment.variables = if cfg.defaultEditor then {
  EDITOR = mkOverride 900 "${editorScript}/bin/editor-emacs.sh";
} else {};
```
