From: "jlebon" <jlebon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_rpm-ostree:_2018.5_=E2=86=92_2019.1?=
Date: Mon, 07 Jan 2019 15:00:31 +0000
Message-ID: <50953.c451962416@nixpkgs.nixlore.dev>
In-Reply-To: <50953@nixpkgs.nixlore.dev>
References: <50953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50953#issuecomment-451962416
X-GitHub-Login: jlebon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, looks like this needs libcurl in the buildroot? We now directly use libcurl in rpm-ostree, though note that rpm-ostree previously already pulled it indirectly through libdnf -> librepo -> libcurl.

> 2018.10 requires an unreleased ostree patch for projectatomic/rpm-ostree#1660.

Yeah, sorry about that. In Fedora, I did https://src.fedoraproject.org/rpms/rpm-ostree/blob/97346cf78023c35149621246a419921b22b4824f/f/0001-Revert-compose-Print-devino-cache-hits-on-commit.patch. Will make sure we release a new OSTree soon.
