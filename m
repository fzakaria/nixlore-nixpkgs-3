From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Use qt5's mkDerivation in packages that otherwise crash
Date: Wed, 22 Apr 2020 11:55:00 +0000
Message-ID: <84673.c617732080@nixpkgs.nixlore.dev>
In-Reply-To: <84673@nixpkgs.nixlore.dev>
References: <84673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84673#issuecomment-617732080
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still think Qt's `mkDerivation` does more harm than good and should not have been introduced. Adding the dependencies (and `wrapQtAppsHook` for programs) should be sufficient. (There is also one minor improvement in debug flag handling but it does not outweigh the loss of compositionality. We should finish https://github.com/NixOS/nixpkgs/pull/71089 to get the debug flag handling to other qt setup hooks.)
