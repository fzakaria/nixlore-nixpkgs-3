From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt macdeploytool complains about not finding qmlimportscanner
Date: Mon, 24 Jun 2019 12:17:46 +0000
Message-ID: <63093.c504985030@nixpkgs.nixlore.dev>
In-Reply-To: <63093@nixpkgs.nixlore.dev>
References: <63093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63093#issuecomment-504985030
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok... I have further investigated and I was wrong... One must indeed pass `-importPath [xxx]` to `qmlimportscanner` to really make it work. One can indeed pass `-importPath [xxx]` multiple times, and probably we shall do it for every entry in `QML2_IMPORT_PATH`. Probably this can be patched... but it seems like we are getting into non trivial patching territory...
