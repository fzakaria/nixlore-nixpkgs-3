From: "erikryb" <erikryb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add x11 service for unclutter-xfixes
Date: Thu, 08 Sep 2016 12:52:33 +0000
Message-ID: <18398.c245587147@nixpkgs.nixlore.dev>
In-Reply-To: <18398@nixpkgs.nixlore.dev>
References: <18398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18398#issuecomment-245587147
X-GitHub-Login: erikryb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. It seems that `BindsTo` is a stronger version of `Requires`, so 
that should also not be used for the same reason. Am I correct in that 
`PartOf` is a weaker version of `Requisite`, that is, does `Requisite` 
also restart or stop `unclutter` when `display-manager` restarts or 
stops? If so, I believe `Requisite` is the best option, as you first 
stated.

On Thu, Sep 08, 2016 at 05:34:35AM -0700, Alexander Ried wrote:

> Well, in my opinion if `display-manager` is not pulled in on it's own, `unclutter` should respect that and just refuse to start.. `PartOf` or `BindsTo` could also be valid choices, that's why I added a :question: :wink:
> 
> ## 
> 
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/18398#issuecomment-245582800
