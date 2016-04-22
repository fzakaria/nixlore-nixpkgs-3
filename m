From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] facetimehd: Only unload module if it is loaded
Date: Fri, 22 Apr 2016 02:53:57 +0000
Message-ID: <14883.c213220752@nixpkgs.nixlore.dev>
In-Reply-To: <14883@nixpkgs.nixlore.dev>
References: <14883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14883#issuecomment-213220752
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`modprobe -r` may be a safer alternative (EDIT: to `rmmod -f`). Then you could simply do `modprobe -r facetimehd || true` or something.
