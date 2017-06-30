From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs-ycmd test failures
Date: Fri, 30 Jun 2017 16:35:11 +0000
Message-ID: <26944.c312314792@nixpkgs.nixlore.dev>
In-Reply-To: <26944@nixpkgs.nixlore.dev>
References: <26944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26944#issuecomment-312314792
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, from reading a bit further in the source:

```elisp
(defcustom ycmd-server-args '("--log=debug"
                              "--keep_logfile"
                              "--idle_suicide_seconds=10800")
  "Extra arguments to pass to the ycmd server."
  :type '(repeat string))
```

So you may want to use `ycmd-server-args` for those log related arguments that I suggested above (I don't know if it makes an material difference, though).
