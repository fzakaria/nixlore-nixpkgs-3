From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cool-retro-term fails to run
Date: Wed, 12 Jun 2019 11:42:54 +0000
Message-ID: <12027.c501236677@nixpkgs.nixlore.dev>
In-Reply-To: <12027@nixpkgs.nixlore.dev>
References: <12027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12027#issuecomment-501236677
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In any case, I confirm this failure on nixpkgs master:
> 
> ```
> QQmlApplicationEngine failed to load component
> qrc:/main.qml:24 module "QtGraphicalEffects" is not installed
> 
> Cannot load QML interface
> ```

QML packages rely on `propagatedUserEnvPkgs` so they cannot be used without being installed to a profile.
