From: "binarin" <binarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitlab: fix module and corresponding test
Date: Sat, 21 Jul 2018 17:24:03 +0000
Message-ID: <43844.c406811139@nixpkgs.nixlore.dev>
In-Reply-To: <43844@nixpkgs.nixlore.dev>
References: <43844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43844#issuecomment-406811139
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli systemd is also responsible, by killing a service few times and slowing everything even more:

    gitlab# [  674.906967] systemd[1]: gitlab.service: Start-pre operation timed out. Terminating.
    gitlab# [  674.989551] gitlab-pre-start[1492]: rake aborted!
    gitlab# [  675.001382] gitlab-pre-start[1492]: SignalException: SIGTERM
