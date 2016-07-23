From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Does it make sense for propagatedBuildInputs to get written out in fixupPhase?
Date: Sat, 23 Jul 2016 01:44:47 +0000
Message-ID: <5483.c234692117@nixpkgs.nixlore.dev>
In-Reply-To: <5483@nixpkgs.nixlore.dev>
References: <5483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5483#issuecomment-234692117
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(triage) Has a solution been reached?

Overwriting a phase always results in the pres and posts to be skipped, imo that should definitely trigger a fat warning on build (if you overwrite a phase and a pre or post is not reached).
