From: "djahandarie" <djahandarie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/supplicant: Don't *stop* supplicant on machine resume. Fixes #51582
Date: Sun, 22 Mar 2020 12:10:39 +0000
Message-ID: <83000.c602189804@nixpkgs.nixlore.dev>
In-Reply-To: <83000@nixpkgs.nixlore.dev>
References: <83000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83000#issuecomment-602189804
X-GitHub-Login: djahandarie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heavily broken? I don’t know if I would say that. `post-resume.target` stops on resume, which works fine for use cases like
```
after = [ "post-resume.target" ];
```
(i.e., a unit which starts for the first time on resume)

But it doesn’t work very well in PartOf (like in the unit in this PR) because PartOf propagates the stop.

It’s confusing, but I’m not sure it’s any more confusing than systemd is overall, nor is it clear some other behavior is possible or appropriate.
