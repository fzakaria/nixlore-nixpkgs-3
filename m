From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add systemd system sleep hook dir
Date: Fri, 28 Nov 2014 06:30:23 +0000
Message-ID: <5162.c64859532@nixpkgs.nixlore.dev>
In-Reply-To: <5162@nixpkgs.nixlore.dev>
References: <5162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5162#issuecomment-64859532
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sounds quite impure to me. I feel such a directory below /etc should only be used by user custom scripts. Stuff inside nixos should just use the normal systemd suspend/resume/post-resume targets. That way nixos and systemd know about the dependency.

Just add the following to services/tasks that need to be run on resume:

```
wantedBy = ["post-resume.target"]
after = [ "post-resume.service" ]
```

More info:
https://github.com/NixOS/nixos/commit/d860f9f78e93952dbd1a5a86692a515b1894eaf0#commitcomment-3938587
