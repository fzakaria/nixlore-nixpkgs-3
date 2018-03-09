From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsettings-qt: init at 0.1.20170824
Date: Fri, 09 Mar 2018 03:50:22 +0000
Message-ID: <36320.c371705449@nixpkgs.nixlore.dev>
In-Reply-To: <36320@nixpkgs.nixlore.dev>
References: <36320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36320#issuecomment-371705449
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I have replaced the dependency on [qt5.full](url) to a dependency on [(qt5.env "my-${qtdeclarative.name}" ([qtdeclarative]))](url).

This replacement is not needed anymore.

It seems that there is a **bug in `qtdeclarative`**: `qmlplugindump` fails because it can not find or load the Qt platform plugin "minimal". A workaround is to keep in the same directory the `qmlplugindump` binary file and a qt configuration file containing the Qt plugins path. Therefore `qmlplugindump` and a configuration file `qt.conf` are being put in a temporary directory in the build directory.
