From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] release-lib: Cache cross nixpkgs evals too, and other fixes
Date: Sat, 03 Nov 2018 12:25:50 +0000
Message-ID: <49565.c435583926@nixpkgs.nixlore.dev>
In-Reply-To: <49565@nixpkgs.nixlore.dev>
References: <49565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49565#issuecomment-435583926
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure the line 

      inherit (pkgsForCross null) pkgsFor;

is wrong. That's probably supposed to be something along the lines of

    pkgsFor = mkPkgsFor null;
