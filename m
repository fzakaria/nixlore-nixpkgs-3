From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Gitlab and provide a NixOS module to host it
Date: Sun, 02 Nov 2014 18:02:56 +0000
Message-ID: <2745.c61416515@nixpkgs.nixlore.dev>
In-Reply-To: <2745@nixpkgs.nixlore.dev>
References: <2745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2745#issuecomment-61416515
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I used redmine as a starting point. Here's something I can't quite figure out though. Gitlab writes an `.authorized_keys` file that contains something like this:

```
command="GITLAB_SHELL_CONFIG_PATH=/var/gitlab/state/shell/config.yml GITLAB_SHELL_SECRET_PATH=/tmp/secret /run/current-system/sw/bin/gitlab-shell key-12",
```

I'm adding `GITLAB_SHELL_CONFIG_PATH` and `..SECRET_PATH`.

The thing about authorized_keys is that it must contain a full path to `gitlab-shell`. I initially used the hardcoded path `${gitlab-shell}/share/gitlab/bin/gitlab-shell` but of course that doesn't work with updating the system because `authorized_keys` only gets written once.

I replaced it with `/run/current-system/sw/bin/gitlab-shell` but that requires gitlab-shell to be in `environment.systemPackages` which seems not optimal. What would be the best way to resolve this?
