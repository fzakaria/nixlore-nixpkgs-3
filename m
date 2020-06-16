From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplipWithPlugin: ppdc not found
Date: Tue, 16 Jun 2020 10:37:58 +0000
Message-ID: <44230.c644683002@nixpkgs.nixlore.dev>
In-Reply-To: <44230@nixpkgs.nixlore.dev>
References: <44230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44230#issuecomment-644683002
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build currently complains that `ppdc` is missing:

```
./createPPD.sh: line 82: ppdc: command not found
gzip: ppd/hpcups/*.ppd: No such file or directory
./createPPD.sh: line 88: ppdc: command not found
gzip: ppd/hpijs/*.ppd: No such file or directory
```

This program comes from `cups`; I believe `hplip` needs `cups` in `nativeBuildInputs`.
