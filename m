From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "phpfpm service: restructured pool configuration"
Date: Wed, 27 Jul 2016 10:50:32 +0000
Message-ID: <17285.c235552022@nixpkgs.nixlore.dev>
In-Reply-To: <17285@nixpkgs.nixlore.dev>
References: <17285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17285#issuecomment-235552022
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin: My reaction to this is more about the non-backwards compatible part, not the new interface itself. I don't mind more structured options, but I'd prefer to have the timespan of a NixOS release to do the migration.

Well, thinking about it, I think there may be a lot of churn in the phpfpm interface going forward if we're going to introduce structured options one by one, so keeping the "text" interface might be a way out for those who like stability (like me). (That's also why I suggested looking into making the interface a untyped "attrset", so we don't impose restrictions on what to generate and hopefully eliminate some churn in the NixOS module.)

Merging this PR does not mean "no structured phpfpm ever", it just means letting poolConfigs live on (for at least a NixOS release more). Structured options can be used side by side with the old interface.
