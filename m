From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitlab: 12.1.6 -> 12.3.5, bundler: 1.17.2 -> 1.17.3
Date: Wed, 02 Oct 2019 06:02:16 +0000
Message-ID: <70216.c537349269@nixpkgs.nixlore.dev>
In-Reply-To: <70216@nixpkgs.nixlore.dev>
References: <70216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70216#issuecomment-537349269
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that `gitlab-shell` still isn't quite right. Trying to push to a repository via SSH appears to fail with:
```
$ git push
/nix/store/wdr7r9vzshv61x0mw00i1gbnggy23vpi-gitlab-shell-7.1.2/lib/gitlab_shell.rb:270:in `repo_path=': Repository path not provided. Please make sure you're using GitLab v8.10 or later. (ArgumentError)
	from /nix/store/wdr7r9vzshv61x0mw00i1gbnggy23vpi-gitlab-shell-7.1.2/lib/gitlab_shell.rb:108:in `verify_access'
	from /nix/store/wdr7r9vzshv61x0mw00i1gbnggy23vpi-gitlab-shell-7.1.2/lib/gitlab_shell.rb:42:in `block in exec'
	from /nix/store/wdr7r9vzshv61x0mw00i1gbnggy23vpi-gitlab-shell-7.1.2/lib/gitlab_metrics.rb:50:in `measure'
	from /nix/store/wdr7r9vzshv61x0mw00i1gbnggy23vpi-gitlab-shell-7.1.2/lib/gitlab_shell.rb:42:in `exec'
	from /nix/store/wdr7r9vzshv61x0mw00i1gbnggy23vpi-gitlab-shell-7.1.2/bin/gitlab-shell:20:in `<main>'
fatal: Could not read from remote repository.
```
