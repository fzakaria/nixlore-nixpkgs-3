From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Use_EnvironmentFile_instead_of_Environment_in_s?= =?utf-8?q?ystemd_units._Closes_#=E2=80=A6?=
Date: Wed, 01 Mar 2017 18:18:28 +0000
Message-ID: <23337.c283423556@nixpkgs.nixlore.dev>
In-Reply-To: <23337@nixpkgs.nixlore.dev>
References: <23337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23337#issuecomment-283423556
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra - Please have a look. I think we also had a bug in that the *entire* line musn't be longer than 2048, and AFAICT we only checked the right hand side of `Environment=`.

Now that I think about it I'm not even sure the assumption holds that `EnvironmentFile` is allowed to have longer lines. I'll have a look at the systemd code.
