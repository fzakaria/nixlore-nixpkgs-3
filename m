From: "mawis" <mawis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lost git over ssh access to GitLab after update
Date: Tue, 17 Dec 2019 20:29:19 +0000
Message-ID: <74978.c566736007@nixpkgs.nixlore.dev>
In-Reply-To: <74978@nixpkgs.nixlore.dev>
References: <74978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74978#issuecomment-566736007
X-GitHub-Login: mawis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I agree that somehow broken `authorized_keys` (with the key being in there several times) should not be “fixed”. This could cause more harm than good (because you cannot know which is the correct entry). But I think the path to `gitlab-shell` should be fixed from hard coded to `/run/current-system/sw/bin/gitlab-shell` (as I read your message from Dec 6 as well).
