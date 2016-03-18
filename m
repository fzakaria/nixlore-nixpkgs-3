From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mfcj470dw: fix missing file error
Date: Fri, 18 Mar 2016 15:04:39 +0000
Message-ID: <14010.c198400208@nixpkgs.nixlore.dev>
In-Reply-To: <14010@nixpkgs.nixlore.dev>
References: <14010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14010#issuecomment-198400208
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand how hard-coding `/run/current-system/sw/bin` paths helps; won't it be in `PATH` already on NixOS? Also, I believe hard-coding store paths will be more portable (so `${coreutils}/bin/rm` instead of `/run/current-system/sw/bin/rm` &c).
