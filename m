From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rstudioWrapper is broken
Date: Thu, 11 Jan 2018 08:09:09 +0000
Message-ID: <33702.c356857422@nixpkgs.nixlore.dev>
In-Reply-To: <33702@nixpkgs.nixlore.dev>
References: <33702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33702#issuecomment-356857422
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm uncertain if this is the right solution, but moving qt to `propagatedBuildInputs` of rstudio seems to make it work.
```
  propagatedBuildInputs = [ qt5.full qt5.qtwebkit qt5.qtwebchannel ];
```
I suppose that making qt5 a dependency of `rstudioWrapper` might also work. Which one is the right solution?
