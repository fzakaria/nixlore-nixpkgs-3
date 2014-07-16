From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] New package: flashrom - update your bios from NixOS
Date: Wed, 16 Jul 2014 22:26:01 +0000
Message-ID: <2916.c49236152@nixpkgs.nixlore.dev>
In-Reply-To: <2916@nixpkgs.nixlore.dev>
References: <2916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2916#issuecomment-49236152
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's better to set `makeFlags = [ "PREFIX=$(out)" ];` than to override phases. Using standard phases reduces the store path size by 24 KiB (I assume because of stripping in fixupPhase).
