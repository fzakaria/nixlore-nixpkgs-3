From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Wed, 23 Jan 2019 02:01:21 +0000
Message-ID: <54425.c456639276@nixpkgs.nixlore.dev>
In-Reply-To: <54425@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#issuecomment-456639276
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running to an error from `gunicorn` trying to start `meta.sr.ht.service`, namely `ModuleNotFoundError: No module named 'email.mime'; 'email' is not a package`. Trying `import email` in `python3` works just fine.

Looks like it was just bad path in `$PYTHONPATH`.
