From: "other-mickk" <other-mickk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualenvwrapper wrapper in a Python environment
Date: Thu, 13 Sep 2018 20:35:02 +0000
Message-ID: <30586.c421144064@nixpkgs.nixlore.dev>
In-Reply-To: <30586@nixpkgs.nixlore.dev>
References: <30586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30586#issuecomment-421144064
X-GitHub-Login: other-mickk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alanctkc I source the result of substituting `source` for `exec` in the wrapper script:
```zsh
source <(sed 's/exec/source/' $(command -v virtualenvwrapper.sh))
```
