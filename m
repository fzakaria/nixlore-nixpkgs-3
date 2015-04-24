From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apps built with Qt 5.3 can locate Qt 5.4 files from QML2_IMPORT_PATH and fail to start
Date: Fri, 24 Apr 2015 23:43:41 +0000
Message-ID: <7457.c96102395@nixpkgs.nixlore.dev>
In-Reply-To: <7457@nixpkgs.nixlore.dev>
References: <7457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7457#issuecomment-96102395
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed in staging. The root of the issue is that we really must not have different versions of Qt 5 on the system, period. If applications are going to pin themselves to old versions of Qt 5, they need to wrap themselves for paths.
