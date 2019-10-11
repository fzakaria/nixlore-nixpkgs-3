From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamlit: init at 0.49.0
Date: Fri, 11 Oct 2019 03:09:33 +0000
Message-ID: <70909.r300448160@nixpkgs.nixlore.dev>
In-Reply-To: <70909@nixpkgs.nixlore.dev>
References: <70909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70909#pullrequestreview-300448160
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would get rid of streamlit.cmd as it's largely useless
```
[nix-shell:/home/jon/.cache/nix-review/pr-70909]$ cat ./results/streamlit/bin/streamlit.cmd
@echo OFF
python -m streamlit %*
```
```
  postInstall = ''
    rm $out/bin/streamlit.cmd # remove windows helper
  '';
```
