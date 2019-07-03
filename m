From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC] nixos-version: Add lsb_release compatibility
Date: Wed, 03 Jul 2019 14:27:08 +0000
Message-ID: <23175.c508116944@nixpkgs.nixlore.dev>
In-Reply-To: <23175@nixpkgs.nixlore.dev>
References: <23175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23175#issuecomment-508116944
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak Sorry for my delayed response. IIRC this was working as expected and I assume the merge conflicts would be easy to resolve - from the technical side it shouldn't be a problem to finish this PR.

However, I do not think that we do actually need this anymore due to `/etc/os-release`, but forgot to close this PR...

So IMO we should re-evaluate if we do still need this, e.g.:
- Do most other distributions still install `lsb_release` by default?
- Do any major guides, manuals, exams, etc. still depend on it?
- Are Nixpkgs maintainers/users for or against this change?

And also if we should use the `lsb-release` package or this shell script.

E.g. http://0pointer.de/blog/projects/os-release.html states the following:
> [...] It's [lsb_release] an optional package in many distributions [...]
