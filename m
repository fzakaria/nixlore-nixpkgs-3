From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-5,kde,kde-frameworks: update
Date: Tue, 31 Mar 2020 10:23:07 +0000
Message-ID: <83435.rc400803062@nixpkgs.nixlore.dev>
In-Reply-To: <83435.patch.31018242a426@nixpkgs.nixlore.dev>
References: <83435@nixpkgs.nixlore.dev> <83435.patch.31018242a426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83435#discussion_r400803062
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/plasma-workspace/0001-startkde.patch b/pkgs/desktops/plasma-5/plasma-workspace/0001-startkde.patch
> @@ -48,21 +48,6 @@ index e0f7004..8ac41fd 100644
>   }
>   
>   QStringList allServices(const QLatin1String& prefix)
> -@@ -184,14 +184,6 @@ void runEnvironmentScripts()
> -         }
> -     }
> -     sourceFiles(scripts);
> --

It is important that `startkde` doesn't contaminate the `XDG_DATA_DIRS` variable. Why is this removed?
