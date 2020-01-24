From: "kitizz" <kitizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ProtonMail Desktop-Bridge 1.1.0 segmentation fault
Date: Fri, 24 Jan 2020 03:56:33 +0000
Message-ID: <54457.c577981546@nixpkgs.nixlore.dev>
In-Reply-To: <54457@nixpkgs.nixlore.dev>
References: <54457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54457#issuecomment-577981546
X-GitHub-Login: kitizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone having this issue in their own libraries, and wanders across this page: this will happen when the Qt Application doesn't have any style set. This can be "fixed" by passing `-style Material`, for example, when running the Qt app. But a better solution is to define a `qtquickcontrols2.conf` in your qrc.

See:
https://doc.qt.io/qt-5/qtquickcontrols2-configuration.html
https://stackoverflow.com/questions/35317843/qml-application-style
