From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs-ycmd test failures
Date: Fri, 30 Jun 2017 16:31:34 +0000
Message-ID: <26944.c312313995@nixpkgs.nixlore.dev>
In-Reply-To: <26944@nixpkgs.nixlore.dev>
References: <26944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26944#issuecomment-312313995
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use emacs, but try enabling logging with something like the following and report back with the results:

```elisp
(set-variable 'ycmd-server-command ("ycmd" "--keep_logfiles" "--stderr=stderr.log" "--stdout=stdout.log"))
```

Depending on whether those tests do or do not run with the same `$PWD`, you may want to provide a full path for those log files so you can easily find them (I don't know elisp, otherwise that's what I would have provided as an example). Hopefully there will be something illuminating in one of those log files.
