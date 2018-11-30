From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: borgbackups.jobs.<name>.paths is mandatory, and shouldn't be
Date: Fri, 30 Nov 2018 12:52:25 +0000
Message-ID: <51267.c443194778@nixpkgs.nixlore.dev>
In-Reply-To: <51267@nixpkgs.nixlore.dev>
References: <51267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51267#issuecomment-443194778
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While investigating this, I found the related issue that since it requires "paths" rather than "strings" it also only works for absolute paths; if you want to back up relative paths (using preHook to make sure they're relative to the right directory) this is impossible. Not sure if that's worth opening a separate issue for.
