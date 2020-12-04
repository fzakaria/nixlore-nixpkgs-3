From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt5.qtbase build fails on darwin
Date: Fri, 04 Dec 2020 10:32:51 +0000
Message-ID: <61585.c738706956@nixpkgs.nixlore.dev>
In-Reply-To: <61585@nixpkgs.nixlore.dev>
References: <61585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61585#issuecomment-738706956
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This could be some sort of sandboxing issue when you have xcode installed.

This saved me today! I had the exact same problem building `python-poppler-qt5`, which depends on `pyqt5`. I had XCode installed previously, and deleting `/Library/Developer` fixed the issue.
