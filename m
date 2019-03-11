From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtbase: Fix paths returned by qmake -query
Date: Mon, 11 Mar 2019 14:07:47 +0000
Message-ID: <57097.c471552675@nixpkgs.nixlore.dev>
In-Reply-To: <57097@nixpkgs.nixlore.dev>
References: <57097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57097#issuecomment-471552675
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil: As Qt by default only checks the application directory for a ```qt.conf``` file, the file generated with this patch most likely has no effect. Also the ```QLibraryInfo``` class act slightly differently if compiled for qmake, which might also have effect.

More information about the mechanism can be found in the [qt.conf chapter](https://doc.qt.io/qt-5/qt-conf.html) of the official documentation.
