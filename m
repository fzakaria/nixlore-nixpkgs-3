From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: reduce rebuild impact [plan]
Date: Thu, 09 Aug 2018 20:26:27 +0000
Message-ID: <44831.c411885898@nixpkgs.nixlore.dev>
In-Reply-To: <44831@nixpkgs.nixlore.dev>
References: <44831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44831#issuecomment-411885898
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we could avoid this sort of mass rebuild by removing the `self` references in `mesa_noglu.stubs`.  It wouldn't help with version upgrades (unless we pin it, which I'm not sure is a good idea).  Maybe we should source the headers from khronos repositories?
