From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab-runner: reload on config change
Date: Sun, 22 Dec 2019 11:47:09 +0000
Message-ID: <74379.c568254890@nixpkgs.nixlore.dev>
In-Reply-To: <74379@nixpkgs.nixlore.dev>
References: <74379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74379#issuecomment-568254890
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bachp 

`gitlab-runner register` asks the user a lot of things (https://gitlab.com/gitlab-org/gitlab-runner/blob/master/commands/register.go#L72), but I assume all that can be pre-populated from the config file.

The registration token is passed down to the `RegisterRunner` command. For now, only `Token` is stored back to the config struct (and the private boolean `registered`, which doesn't end up in config):
https://gitlab.com/gitlab-org/gitlab-runner/blob/master/commands/register.go#L254
