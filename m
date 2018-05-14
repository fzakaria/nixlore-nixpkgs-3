From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapPython breaks python programs that uses parantheses around future imports
Date: Mon, 14 May 2018 16:44:18 +0000
Message-ID: <40427.c388884067@nixpkgs.nixlore.dev>
In-Reply-To: <40427@nixpkgs.nixlore.dev>
References: <40427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40427#issuecomment-388884067
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 `exec` preserves the module name; `runpy.run_path` changes it to the given `run_name` argument (so we just pass in `__name__`).

BTW if we no longer need a shell script wrapper, we can get rid of the `argv[0]` kludge, right?
