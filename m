From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to install pyside with nix on osx sierra
Date: Tue, 09 May 2017 02:13:19 +0000
Message-ID: <25619.c300041989@nixpkgs.nixlore.dev>
In-Reply-To: <25619@nixpkgs.nixlore.dev>
References: <25619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25619#issuecomment-300041989
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the actual error:
```
/private/var/folders/vv/17b_hycx691699h20v458fnh0000gn/T/nix-build-python2.7-pyside-1.2.4.drv-0/PySide-1.2.4/plugins/customwidget.h:27:10: fatal error: 'QtDesigner/QtDesigner' file not found
#include <QtDesigner/QtDesigner>
         ^~~~~~~~~~~~~~~~~~~~~~~
```
To me that suggests that on Darwin, Qt is supposed to produce a .framework, and perhaps our common Qt builder doesn't build that. Someone more Qt-focused might want to chime in. Perhaps @periklis, who knows both Qt and Darwin?
