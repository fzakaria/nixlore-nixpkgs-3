From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nginx: expose generated config and allow nginx reloads
Date: Sat, 13 Apr 2019 23:22:56 +0000
Message-ID: <57429.r226372848@nixpkgs.nixlore.dev>
In-Reply-To: <57429@nixpkgs.nixlore.dev>
References: <57429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57429#pullrequestreview-226372848
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This needs to move forward :(. The current implementation feels broken and we have had quite a few PRs proposed, all 'died' because we couldn't come up with a solution where everyone agrees on all aspects.

This PR looks good. I like the tests :+1:.

The name `exposeConfig` doesn't seem to match the intent, but we might want to split `exposeConfig` from `enableReload` and `assert enableReload -> exposeConfig`. That way a user can explicitly set whether to reload/restart in addition to explicitly defining whether to 'expose' the config.

Another suggestion for the name `exposeConfig`: `configInEtc`.

As for the `enableReload` suggestion, how about `reloadIfChanged`, inheriting the naming from the systemd configuration?

Lastly, the default should be `true` to lessen the number of 'wtfs'. But for backwards compatibility it is better to have it on `false`. Is this a use-case where relying on `stateVersion` is an option?

You've got my approval. All my suggestions are optional and may be ignored if it helps moving this forward. I feel this PR is at least a step in the right direction, if not the solution to the issue.

Reviewed-by: bobvanderlinden <bobvanderlinden@users.noreply.github.com>
