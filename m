From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sway: add programs.sway.extraOptions
Date: Thu, 09 Jan 2020 21:30:24 +0000
Message-ID: <76437.r340826785@nixpkgs.nixlore.dev>
In-Reply-To: <76437@nixpkgs.nixlore.dev>
References: <76437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76437#pullrequestreview-340826785
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@gnidorah sorry for the delay and thanks for the ping :)

I gave it a test and the build did fail if the GTK wrapper was enabled:
```
/build/.attr-0: line 11: --add-flags: command not found
```

I pushed a fix that tries to simplify the `wrapProgram` mess I've created... :o :D
(And I've added an extra note about opening issues with proprietary drivers as upstream would most likely want us to do this.)
Are you ok with these changes?

Reviewed-by: primeos <primeos@users.noreply.github.com>
