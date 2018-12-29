From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: gitlab-runner: Allow reload instead of restart on configuration change
Date: Sat, 29 Dec 2018 22:49:36 +0000
Message-ID: <53048.c450526094@nixpkgs.nixlore.dev>
In-Reply-To: <53048@nixpkgs.nixlore.dev>
References: <53048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53048#issuecomment-450526094
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this will work - given how the config file currently is being used, both from NixOS and gitlab-runner for some internal state- detailed explanation [here](https://gitlab.com/arianvp/nixos-gitlab-runner).

I guess this change will simply overwrite state set by gitlab-runner, like the runner token derived from the registration token.

Maybe we should complete [gitlab-runner.nix](https://gitlab.com/arianvp/nixos-gitlab-runner/blob/master/gitlab-runner.nix) w.r.t. plain docker builds and multiple runners, while deciding on how to continue with backwards compatibility.

cc @arianvp
