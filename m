From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt applications cannot find qt translations
Date: Mon, 11 May 2020 11:05:12 +0000
Message-ID: <86054.c626634880@nixpkgs.nixlore.dev>
In-Reply-To: <86054@nixpkgs.nixlore.dev>
References: <86054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86054#issuecomment-626634880
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is caused by our multi-derivation Qt build, that is by building each module as a separate package. However, I suspect it's even worse: that applications may not find _their own_ translations, which won't be at the (read-only) `QLibraryInfo::TranslationPath`.
