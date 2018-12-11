From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dsview: init at 0.99
Date: Tue, 11 Dec 2018 23:09:56 +0000
Message-ID: <51796.rc240826933@nixpkgs.nixlore.dev>
In-Reply-To: <51796.patch.3facb3bf793b@nixpkgs.nixlore.dev>
References: <51796@nixpkgs.nixlore.dev> <51796.patch.3facb3bf793b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51796#discussion_r240826933
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/dsview/install.patch b/pkgs/applications/science/electronics/dsview/install.patch
> @@ -0,0 +1,15 @@
> [...]
> +@@ -403,8 +403,8 @@ install(DIRECTORY res DESTINATION share/${PROJECT_NAME})
> + install(FILES icons/logo.png DESTINATION share/${PROJECT_NAME} RENAME logo.png)
> + install(FILES ../NEWS DESTINATION share/${PROJECT_NAME} RENAME NEWS)
> + install(FILES ../ug.pdf DESTINATION share/${PROJECT_NAME} RENAME ug.pdf)
> +-install(FILES DreamSourceLab.rules DESTINATION /etc/udev/rules.d/)
> +-install(FILES DSView.desktop DESTINATION /usr/share/applications/)
> ++install(FILES DreamSourceLab.rules DESTINATION etc/udev/rules.d/)
> ++install(FILES DSView.desktop DESTINATION usr/share/applications/)

```suggestion
+install(FILES DSView.desktop DESTINATION share/applications/)
```
