From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screengrab: init at 2016-02-24
Date: Fri, 14 Oct 2016 23:28:16 +0000
Message-ID: <19561.rc83517107@nixpkgs.nixlore.dev>
In-Reply-To: <19561@nixpkgs.nixlore.dev>
References: <19561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19561#discussion_r83517107
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxqt/optional/screengrab/build-date-time.patch b/pkgs/desktops/lxqt/optional/screengrab/build-date-time.patch
> @@ -0,0 +1,22 @@
> [...]
> +     _ui->setupUi(this);
> +     _ui->labAppName->setText(_ui->labAppName->text() + QString(" **") + qApp->applicationVersion() + QString("**"));
> +
> +-    QString versionInfo;
> +-    versionInfo = tr("built on ");
> +-    versionInfo.append(__DATE__);
> +-    versionInfo.append(" ");
> +-    versionInfo.append(__TIME__);

There modifications in nixos which replaces `__DATE__` and `__TIME__` by deterministic values. So this is not required.
