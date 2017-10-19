From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixcloud.email:_a_simple_yet_powerful_abstracti?= =?utf-8?q?on_for_a_basic_mailser=E2=80=A6?=
Date: Thu, 19 Oct 2017 13:52:53 +0000
Message-ID: <29366.c337914586@nixpkgs.nixlore.dev>
In-Reply-To: <29366@nixpkgs.nixlore.dev>
References: <29366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29366#issuecomment-337914586
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-raymond we started `nixcloud.email` with 4 patches to nixpkgs and are down to 1 patch (`nixcloud.email` not counted). so yes, we need to modify other services in order to react to implementation detail adaptions.

originally we modified:

* postfix
* spamassassin
* dovecot
* opendkim

from which only a patch to `opendkim` is still open as a PR. yes, we rely heavily on that functionality being able to modify services in nixpkgs i'd say.

do you see a way around this besides forking nixpkgs and maintaining many patches on top of nixpkgs?
