From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nzbget: 16.4 -> 17.0-r1686 and nzbget service
Date: Fri, 13 May 2016 18:57:36 +0000
Message-ID: <15435.c219130764@nixpkgs.nixlore.dev>
In-Reply-To: <15435@nixpkgs.nixlore.dev>
References: <15435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15435#issuecomment-219130764
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra can you expand a bit on your comments above (especially the first 2)?
I am not sure what changed and/or is different compared to all the other services that makes them bad.
Thanks!

Static uid: As I understood the discussion in #6843 there might be issues when a service is writing data to disk and dynamic ids are used. This is done extensively by nzbget (config, temp files, downloads).

Options: Running nzbget under a different user and/or group is a common case. It is often the easiest (and thus common) solution to run indexers, downloaders (like nzbget) and media servers under the same user/group to avoid permission problems.
