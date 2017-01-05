From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meld-3.16.4 from unstable channel crashes
Date: Thu, 05 Jan 2017 09:19:12 +0000
Message-ID: <21669.c270598467@nixpkgs.nixlore.dev>
In-Reply-To: <21669@nixpkgs.nixlore.dev>
References: <21669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21669#issuecomment-270598467
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe there are purity problems in meld.  At least in my case it somehow picks up GIO/gvfs modules from the environment, which is what I suspect to cause a crash for one older version (which used to work fine for me).  We've had similar problems already #1357.
