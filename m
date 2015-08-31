From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WIP] Make GCC 5.x the default
Date: Mon, 31 Aug 2015 17:07:19 +0000
Message-ID: <8729.c136430086@nixpkgs.nixlore.dev>
In-Reply-To: <8729@nixpkgs.nixlore.dev>
References: <8729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8729#issuecomment-136430086
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the choice of ABI to use is independent of the -std option used to compile your code

I believe for any decent packages the problems will be build-time only, i.e. Hydra will discover them and then we can decide. (Well, I hope no packages depend on _implementation_ details that weren't guaranteed by C++ standard.)

Note that Fedora's main reasoning to keep the old ABI was that they didn't have enough time for a mass rebuild :-D http://developerblog.redhat.com/2015/02/10/gcc-5-in-fedora/
