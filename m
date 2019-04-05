From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dde-network-utils: init at 0.1.2
Date: Fri, 05 Apr 2019 23:32:02 +0000
Message-ID: <59038.c480451968@nixpkgs.nixlore.dev>
In-Reply-To: <59038@nixpkgs.nixlore.dev>
References: <59038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59038#issuecomment-480451968
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Look at this line at the source code: https://github.com/linuxdeepin/dde-network-utils/blob/master/networkworker.cpp#L83:
``` c++
    const bool isAppProxyVaild = QProcess::execute("which", QStringList() << "/usr/bin/proxychains4") == 0;
```
Is it ok to keep the program `which` as it is, without a path? It should be found in the `$PATH`, because `which` is in `buildInputs`.
