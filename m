From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC wrapper fails inside FHSUserEnv
Date: Tue, 28 Jun 2016 16:00:45 +0000
Message-ID: <16487.c229095984@nixpkgs.nixlore.dev>
In-Reply-To: <16487@nixpkgs.nixlore.dev>
References: <16487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16487#issuecomment-229095984
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try adding `extraOutputsToInstall = [ "dev" ];` -- it's needed now to avoid pulling headers and static libraries for those who don't use them.
